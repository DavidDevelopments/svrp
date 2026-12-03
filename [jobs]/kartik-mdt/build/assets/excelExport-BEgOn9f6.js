import{s as f,f as n}from"./index-DBR-xfco.js";const S=async(l,o,d,i)=>{let e=`<?xml version="1.0" encoding="utf-8"?>\r
`;e+=`<?mso-application progid="Excel.Sheet"?>\r
`,e+=`<Workbook xmlns="urn:schemas-microsoft-com:office:spreadsheet"\r
`,e+=` xmlns:o="urn:schemas-microsoft-com:office:office"\r
`,e+=` xmlns:x="urn:schemas-microsoft-com:office:excel"\r
`,e+=` xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet"\r
`,e+=` xmlns:html="http://www.w3.org/TR/REC-html40">\r
`,e+=` <Styles>\r
`,e+=` <Style ss:ID="HeaderStyle">\r
`,e+=` <Font ss:Bold="1" ss:Color="#FFFFFF" ss:Size="11" />\r
`,e+=` <Interior ss:Color="#0F172A" ss:Pattern="Solid" />\r
`,e+=` <Alignment ss:Horizontal="Center" ss:Vertical="Center" />\r
`,e+=` </Style>\r
`,e+=` <Style ss:ID="RowStyle">\r
`,e+=` <Alignment ss:Horizontal="Left" ss:Vertical="Center" />\r
`,e+=` </Style>\r
`,e+=` <Style ss:ID="TitleStyle">\r
`,e+=` <Font ss:Bold="1" ss:Size="14" ss:Color="#0F172A" />\r
`,e+=` <Alignment ss:Horizontal="Left" ss:Vertical="Center" />\r
`,e+=` </Style>\r
`,e+=` </Styles>\r
`,e+=` <Worksheet ss:Name="${l.replace(/[\[\]\*\?\/\\:]/g,"")}">\r
`,e+=` <Table>\r
`,o.forEach(r=>{e+=` <Column ss:Width="${r.width}" />\r
`}),e+=` <Row ss:Height="25" />\r
`,e+=` <Row ss:Height="30">\r
`,e+=` <Cell ss:MergeAcross="${o.length-1}" ss:StyleID="TitleStyle"><Data ss:Type="String">${l.toUpperCase()}</Data></Cell>\r
`,e+=` </Row>\r
`,e+=` <Row ss:Height="15" />\r
`,e+=` <Row ss:Height="24">\r
`,o.forEach(r=>{e+=` <Cell ss:StyleID="HeaderStyle"><Data ss:Type="String">${r.header}</Data></Cell>\r
`}),e+=` </Row>\r
`,d.forEach(r=>{e+=` <Row ss:Height="20" ss:StyleID="RowStyle">\r
`,o.forEach(t=>{const s=r[t.header]??"",p=typeof s=="number",m=p?"Number":"String",y=p?s:String(s).replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;").replace(/"/g,"&quot;").replace(/'/g,"&apos;");e+=` <Cell><Data ss:Type="${m}">${y}</Data></Cell>\r
`}),e+=` </Row>\r
`}),e+=` </Table>\r
`,e+=` </Worksheet>\r
`,e+=`</Workbook>\r
`;const a=new Blob([e],{type:"application/vnd.ms-excel"}),c=`${i.replace(/[^a-zA-Z0-9_\-]/g,"_")}.xls`;if(window.invokeNative!==void 0||navigator.userAgent.includes("FiveM"))try{const r=await f(a,{kind:"export",filename:c,mimeType:"application/vnd.ms-excel"});if(!r||!r.ok||!r.url){n("notify",{title:"Export Error",description:`Upload failed: ${(r==null?void 0:r.error)||"unknown error"}. Check ServerConfig.Gallery in shared/server_config.lua.`,type:"error"});return}const t=r.url;try{await navigator.clipboard.writeText(t)}catch{}await n("sendPdfUrlToDM",{pdfUrl:t,type:"excel",recordId:i.substring(0,15)}),n("notify",{title:"Export Successful",description:"Excel spreadsheet sent directly to your Discord DM, and copied to your clipboard!",type:"success"})}catch(r){n("notify",{title:"Export Failed",description:`Failed to export Excel sheet: ${r.message||"Unknown network error."}`,type:"error"})}else{const r=URL.createObjectURL(a),t=document.createElement("a");t.href=r,t.download=c,document.body.appendChild(t),t.click(),document.body.removeChild(t),URL.revokeObjectURL(r)}};export{S as e};
