class ProcessXmlJob < ApplicationJob
  queue_as :default

  def perform(document_id)
    document = ActiveStorage::Blob.find_signed(document_id)
    xml_data = Nokogiri::XML(document.download)

    document_data = DocumentData.new(
      user_id: document.attachments.first.record_id, # Assuming the user who uploaded
      serie: xml_data.xpath('//serie').text,
      nNF: xml_data.xpath('//nNF').text,
      dhEmi: xml_data.xpath('//dhEmi').text,
      emit: xml_data.xpath('//emit').to_s,
      dest: xml_data.xpath('//dest').to_s,
      products: xml_data.xpath('//det').to_s,
      icms: xml_data.xpath('//vICMS').text.to_d,
      ipi: xml_data.xpath('//vIPI').text.to_d,
      pis: xml_data.xpath('//vPIS').text.to_d,
      cofins: xml_data.xpath('//vCOFINS').text.to_d
    )

    document_data.save
  end
end
