Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233961;
	b=3kUkAIb6lQ5Xg5jqYmqrPb+bVt1WQprHNOiLiulgF/sDOHS8FjwCNooDIB3xS9Q++tmR
	 W1c/m6C380RqIc6Odj7rH8JO+fDWC8DOofI8mc8nuYlO5lkTo0XKRQbcYFgsc2Mqc54v1
	 g+aapwsaZphLsvaIEsxtc1/nimBVLFUmxbJZ2pC1zbjIE214nEkqRJMmuQO8HXjNcJtPg
	 PY7bBQ66f2e7JqOt+cxxSlcmxMfC17+5gR+TFKiln9bNCTOVx4TihxOxydQsYA36z1uoc
	 qe3Vj6zcaXfn84GBYkHsJ6cfSUrrp2Pjs7BwhHUky9RFjgSHgV+h5oEv17Tm4cbN8nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233961;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=MsfE91Fr6GohKj8emGQD1KC/BCoVXoNYc44bEBuugLQ=;
	b=UldRu3sJRULhQDTpfNcMEwripDo/tluFNUnSuTUj10denM+2i7zqqZSHAm4rBnXX6stw
	 ML54i5J9OFzFktofK5sDhR1TQdH5OW+57YOINUBHgY6IbVYBhFV/v3e5LORqyV41K+HHY
	 lwxxww8iij7oaQT6kSxWG9v4LHScQ0xyb5wy2T+nP66/g9z0I0XKo9m8rgPbv3h9dtxNX
	 VSY9yp7Cy/lCxlbjrVauh5bU4JD7NFEa21CsOZN61FEmqMr7W0tIke3Ajmga6/hPdqp6e
	 8ZX3eDnFTwYxHWDZEJTcmxFDc2FsUVB4yXmsJbsX5+OfA2H/Zn6OKGwn6balpeH+BDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=IkWS7blU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24D9606A329;
	Mon, 14 Dec 2026 07:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C24D9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=IkWS7blU
ARC-Seal: i=1; a=rsa-sha256; t=1797233914; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=O6Tc/BXHv3W0KliqBRREd6Lf7AVnPC5pPqRlvjs0GSEEUdpjEUT3t2s/EyRZnSWA/es4cI+3Qaf6LDb0YuKX5eaqxF/1/TlWf8lnY+A3+9yWrNqUEZQ4oXAZpP5mtLh7NOcr9aCqOSsJMtEhetfnIxGI9x6IcyCUZyLk7iTarCg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797233914; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=MsfE91Fr6GohKj8emGQD1KC/BCoVXoNYc44bEBuugLQ=; 
	b=cSf1yJdI6Ei58HLJzEyoTR7hy8raMk3G6yPpHl3aXA1dIPNVVAGNxPJ+7XlswUJO8snpSLBytUo3skoK/WfdcOQieHd8shh+zuryevZcPJwm/vvwWrvRj15DriMK3eYe5odzHJiSosofVMwP5vJBPTSftld0iwnfBJ4ViTcG7+o=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=IkWS7blUQy1omhlBzb9/hTkzNSzrtj4RTfIvW3YjFQ85vzczqO1oRYUj8VkK+qf85j5KXdeOya+NSVa0oGz5Y4pms/5F49gOa/EfaNqeQyh1uWU+xfluVDAb0fe2LI25LqFJLl0HuDIRmbnqK8Ox01ZgM70BcNFW0LKuSh7UjJo=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=MsfE91Fr6GohKj8emGQD1KC/BCoVXoNYc44bEBuugLQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797233912512142.23982167253132;
	Mon, 14 Dec 2026 13:08:32 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 07:38:24 +0000
Subject: [PATCH 1/2] scsi: ufs: qcom,sc7180-ufshc: dt-bindings: Document
 the Camano UFS Controller
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-camano-ufs-v1-1-aed11c84f7ec@inferno0230.in>
References: <20261214-camano-ufs-v1-0-aed11c84f7ec@inferno0230.in>
In-Reply-To: <20261214-camano-ufs-v1-0-aed11c84f7ec@inferno0230.in>
To: Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the UFS Controller on the Camano SoC.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml b/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
index fed3e3c1a064..5a69729534af 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
@@ -15,6 +15,7 @@ select:
     compatible:
       contains:
         enum:
+          - qcom,camano-ufshc
           - qcom,halliday-ufshc
           - qcom,milos-ufshc
           - qcom,msm8998-ufshc
@@ -42,6 +43,7 @@ properties:
           - const: qcom,ufshc
       - items:
           - enum:
+              - qcom,camano-ufshc
               - qcom,halliday-ufshc
               - qcom,milos-ufshc
               - qcom,msm8998-ufshc

-- 
2.56.1

