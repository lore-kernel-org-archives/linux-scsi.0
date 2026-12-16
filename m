Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420442;
	b=tAhjgbX5e6n2LGRVIO6CSK19gdrQhznxwdkTHQ/cAfXRiirPGprjZcO3sfjHk2KPwCJ0
	 KHG75idD3OMi89q+PS/WkluAO0CbwLSVG2cGLL1+I/OMCQgPH4qte7RIiFpqN2jC2JiuS
	 nuFlxsquQZ0+e+jJKbQ+fKk74d68N8C1inPsbUfEYT3Q2T00y5oKQeaWQmCmVkTcNqfSK
	 UP9l0MYlhLq9rjtDhcoq6DAkXLW6jq9mJ1TmpFCLVtrH+eadNRiuFn10yueHXSGiXXuVN
	 lVIrLLCFsDOAKYQvHMbcIzb0xk9osWhRJLZsgUETTTgGQI2ecllFdTeKpwL/0r6vNZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420442;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=GTClubOwbjybyRBWWtUbzG++wJG9vV1jJL2Vd/sKnHc=;
	b=HP/pstMP6UXPxj3N9giPSWiFX3KNoBKWs4nmM0KPYBAuaGnPlJfr5ulZ6Qx3FXMEmBLI
	 ta71Qo8mRF/WkgyessyDAvfphB/upBzeVYGuz+N0cElu8bRfcW+G7jklX4EYQ9SEhKAul
	 xeGji0xOuuMgwpsJ+CFtmZrb/LHNzdF/YVLwNzOlDrnnU3NI7CaNx1T9C0I6D7WThB2X4
	 fBMk/i9yNbE8qkXzPbREGZ8Cvq5B0zxarrE+aegsEa/TemRC5gfK1muvm6VV7zhb4jszn
	 EoooiX+dTyhIJ6TqsmRwQcLjgD799W+VTI2JcmsPWIrnDIidFsMD/QAqj5MAcyWLfwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=I9Wg+qbV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BCB606A31D;
	Wed, 16 Dec 2026 11:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8BCB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=I9Wg+qbV
ARC-Seal: i=1; a=rsa-sha256; t=1797420385; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Fe0nErsfUM5bYiB2udbRuOuorYzpQy7FXlv3T4XY7pcjKmhr3pHhU50xQNUO8NIoubV6heDQsIY6LPYpZp79WDYSAQtlT7Cdx56ipj9goemLY5/8fBKSyAJCFHM3UIeqFrZzSKrE/zLXAdSMcx40VtPpbrx3HxhHd2oedM83sTk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797420385; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=GTClubOwbjybyRBWWtUbzG++wJG9vV1jJL2Vd/sKnHc=; 
	b=IogILZGCGki52jLdhKyWPrvZc6BiKig2S9Mz6lkDA+C8O9ZM3woXGf6quJ25xZFJiHonxeaD05uBdKic4ksLBFvMCcN6zSLZtFnwwGS+kOuRuDroLuSIpLoe/b8BrXDWbx2O2aTTM40sKqOIm0G7L2XjK5N8UbyZUpCXMmnxxcQ=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=I9Wg+qbVnBptahzORRWlHpLySOwky1X3ccHBcyKS7bhY+R1yrDR5oABMmrnQxOCjcGEV7kz08nAi615/aQ/bOGq+pRPNOIwGVRumHANpwsjkh4TvWbOIfeKcros0dIA/JLrT9vQfepkmJDz8cUZ5oCNIOBq7E1xeStQCgPY5itE=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=GTClubOwbjybyRBWWtUbzG++wJG9vV1jJL2Vd/sKnHc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797420383461978.2493154374995;
	Wed, 16 Dec 2026 16:56:23 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Wed, 16 Dec 2026 11:26:07 +0000
Subject: [PATCH v2] scsi: ufs: qcom,sc7180-ufshc: dt-bindings: Document the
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
Message-Id: <20261216-camano-ufs-v2-1-f9376ff2b02e@inferno0230.in>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ7CIBBFr9LMWgxDiRpX3sN0gTDYMREMtETTc
 Hdp3bp8yfvvL5ApMWU4dwskKpw5hgZq14EdTbiTYNcYlFQHVKiFNU8Toph9FlL16JTpjZYO2uC
 VyPN7i12HH+f59iA7rYXVGDlPMX22t4Kr9zdcUEhhyCHak/ZHshcOnlKI7VHuOcBQa/0CG5RS3
 rsAAAA=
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
Changes in v2:
- Use qcom,milos-ufshc as fallback and drop the driver patch, the
  controller is compatible with Milos (Krzysztof)
- Drop Krzysztof's Reviewed-by, the binding changed.
- Link to v1: https://patch.msgid.link/20261214-camano-ufs-v1-0-aed11c84f7ec@inferno0230.in
---
 Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml b/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
index fed3e3c1a064..04e54aa57aff 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
@@ -40,6 +40,12 @@ properties:
               - qcom,x1e80100-ufshc
           - const: qcom,sm8550-ufshc
           - const: qcom,ufshc
+      - items:
+          - enum:
+              - qcom,camano-ufshc
+          - const: qcom,milos-ufshc
+          - const: qcom,ufshc
+          - const: jedec,ufs-2.0
       - items:
           - enum:
               - qcom,halliday-ufshc

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261214-camano-ufs-0231d2a3a40d

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

