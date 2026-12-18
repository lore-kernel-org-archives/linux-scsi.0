Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797579322;
	b=MQRqcEFCPqf5oqXGzSw1Mnr7a6PDzBsjY5OEyhGq3quyNkixRBAJKGKPO6tKgIi8S4pg
	 AyRwAnC9ToxoC+C2rB9r9xQz86uPzsFPxZ9Cz0veI532QOCKNRT7oGLnJb+7XjOmRhTX1
	 6YSzOcQVZs9OopB71rUUvwZL7bsIYVnUBF0l2DFUe8qyvO4JtcRyiQUxGf7uKIYFHMSG8
	 zk3OeS6uFgRQzkmAt4myAqqnCTHeJAMn1Fu40mC11av2fw92wJemBL6k85c4rJJVzOi+U
	 6fUHfldQpT0jT8sUnL5kkiSNhf/cAT3dtRUP6fWRQl8QSRmVET1NTNDXUJhYsQGSmgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579322;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=LZlW7L+38d4oYLzXZB+ea++7j16hf5MJc60PMFyS500=;
	b=mJhOfJcNR6GSRKeJ83nakNo+5uhDgsfiHCRyD+OnTW/n9iIcExNh5NJREiDukQSsBkWF
	 Zp7bFBLqAUyZxW71AWcRrI03Gv0wIjo2bLoBEbgnLMg+or7FmZaOabJT+ukHPl5ayOJTQ
	 PyVpBAbhOoyyEook6kBGWz3P5Gm6DwRtccwRP7vzwhuMcefuNxusZEJ+ciD8Y4Qx1mjhU
	 odMBkIsKGoQgzxVBMfp4qE0SIbnP8WgIeNXwPIeRtRKwQwAJwZL18HogRwFSEgnKoKQF/
	 HPi59DnzzYoTozQHcdY+ZsBOyz57N72ju7Ir4uBx3or2stBh/VWCStqycqOpIP/dmow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=J2EQxQbY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61729606A32D;
	Fri, 18 Dec 2026 07:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61729606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=J2EQxQbY
ARC-Seal: i=1; a=rsa-sha256; t=1797579274; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=IlVLzuR4yD/IMiJmOzgllNr7gdTTB70w5mmizi15UNiz/Gv0PJChr2YiYC7oNYtTtBeonL0mUZRC1OD7fhcSF7NL9VCyCkRiWLMc9UkfnGXaJuhrpMdw92i5m9I2h3HhoaLG/OD9EJ9UoFzFlrML5Vp+bFz7IBblbLnkfDApEt8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797579274; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=LZlW7L+38d4oYLzXZB+ea++7j16hf5MJc60PMFyS500=; 
	b=Xw36nvLV5fz1m0rZiI5zlDomIvYS/9vqDlsZ4azRaBPZqxgmldqwmlote3bW+BFCigyJ7rCz92R9S1J6Ps/jdQ0fkq3nOEau3SrDmiULCOyewDF6STEoOzVJocDzCcBhWm1cjWi6So5UBJe/xqCpZD1aUCSP30kgej+XKxniGpU=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=J2EQxQbYazXFv+QF7Ujm6h7zK+ZqtPz2k+36rdcSwvD6N+rmDwiK4qY3ZJZ6XYemQsnAdejVnrRgSpbG+fRB5bvH6z7bP68AFHGfCH9ipoZTz3V+gyP1b44JB/oGKMqJLMwdpEKus6+T+9bKplG7bROlStgnazC3gHFHg0GZXvM=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=LZlW7L+38d4oYLzXZB+ea++7j16hf5MJc60PMFyS500=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 17975792714096.634547563363299;
	Fri, 18 Dec 2026 13:04:31 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 07:34:21 +0000
Subject: [PATCH v3] scsi: ufs: qcom,sc7180-ufshc: dt-bindings: Document the
 Camano UFS Controller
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
Message-Id: <20261218-camano-ufs-v3-1-cdd219ce26e8@inferno0230.in>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NwQ7CIBAFf6Xh7BpYmlY9+R/GA4XFYiI10BJN0
 38X6kWjx0nezJtZpOAoskM1s0DJRTf4DHJTMd0rfyFwJjNDjo1AUYNWN+UHmGwEjlIYVFLV3LA
 s3ANZ91hjp/Ob49RdSY+lUBa9i+MQnutbEmX3N5wEcFBkhNC72rakj85bCn7Ij3zrPCv1hJ9+8
 +UjCLB72TbWYseRfvxlWV6iCA5B+wAAAA==
X-Change-ID: 20261214-camano-ufs-0231d2a3a40d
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

Document the UFS Controller on the Camano SoC. It is compatible with the
one on Milos: it has the same clocks, resets and interconnects, and like
on Milos the UFS PHY loses its state over system suspend, so the
controller and device have to be powered down. Use the Milos compatible
as fallback.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
Document the UFS controller on the Qualcomm Camano SoC (e.g. SM7550).
It is compatible with the one on Milos, so it uses qcom,milos-ufshc
as fallback and needs no driver change.

Tested on the OnePlus Nord CE 4.
---
Changes in v3:
- Drop "jedec,ufs-2.0" from the compatible list (Krzysztof)
- Link to v2: https://patch.msgid.link/20261216-camano-ufs-v2-1-f9376ff2b02e@inferno0230.in

Changes in v2:
- Use qcom,milos-ufshc as fallback and drop the driver patch, the
  controller is compatible with Milos (Krzysztof)
- Drop Krzysztof's Reviewed-by, the binding changed.
- Link to v1: https://patch.msgid.link/20261214-camano-ufs-v1-0-aed11c84f7ec@inferno0230.in
---
 Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml b/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
index fed3e3c1a064..665bffad7240 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
@@ -35,6 +35,11 @@ select:
 properties:
   compatible:
     oneOf:
+      - items:
+          - enum:
+              - qcom,camano-ufshc
+          - const: qcom,milos-ufshc
+          - const: qcom,ufshc
       - items:
           - enum:
               - qcom,x1e80100-ufshc

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261214-camano-ufs-0231d2a3a40d

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

