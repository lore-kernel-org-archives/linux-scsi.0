Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233955;
	b=upstaIO9QYjP/1ZeAcVlqHZFwwrNaoCksZGrAEkQDuJDekdk14CMVaSUSgtVn5oILxFx
	 cLcILLv6esBenYA6EJfSeDaKQC3T4cferk848Lrw7G8BZJoo5PTnE3Br9Bkrvn0XRcN9x
	 Ewc+9ciQc5KoqTK9AB3z63QIuH8cKowHeo1xxIrDmlrie9iAeylv3FrK/bpnMh5OVHrwP
	 nKRFiLwBjRwvtMrR0+w7p8uGXwXG2VvEgPc4k1IxDYihwFgk+/PDd+1RYC5ieu7IhQR5E
	 gp6J6cCstPCSwJButueDMlDIBvH5T0xKa9INmDvR79GNRi3FoLjS9S1hZvqOtgANIbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233955;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=GaHQAEOGP044RJCbjEtm48dr4CtREZ55TbqKL7f3/30=;
	b=b+KYRxLTTiBuSxb6NqbcHhGksyF1sJNpjkKDSJiQES0hUQdv39TSpNkiyYGDLPMNRHAW
	 IbojRrPOX3o9RNBwR4HHvQc4M1MifKw8c8z3xrGT/3trwlC6I1FK8PIVbjmf4zIR6NXjM
	 3xZucbt3kfqVp6/H8MSGlU3aG5muGuRF1aAzyVwO4dpgTCjwtXlR3dMN5QnaZw1Zdqyqq
	 qEASbSeXzBufOK6wmFmkT2WFZQVz30HEqAA6DiVCuCF8VjmKWvlbr61C4Lrxwp8RGxcHI
	 ++eeFMtV0956PzPDLXLz3Wops+IcFld6jEM9l33KyO8O3NA2EDLKw1W/+C/E4eqJB7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=bW5oXf1A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D69606A327;
	Mon, 14 Dec 2026 07:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D69606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=bW5oXf1A
ARC-Seal: i=1; a=rsa-sha256; t=1797233914; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Od+grPn0bZZHrhvE2yKodLHemMK1H+kezHlj/fUgK+gpqMxOD9ubIsPTX5KyuNLEhFKw8srfyJ0YXpvJBLXkWkvw8Z0+Ho9XzHbC0munX6wv6ezvRu2EPnWBmKu5Q6WD69IzWA3YEVLVV2KETvEiMtLs2oqfVF7LIP38J+Y5BxA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797233914; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=GaHQAEOGP044RJCbjEtm48dr4CtREZ55TbqKL7f3/30=; 
	b=TnZZYyUbx+EQIRSh93uHOhuGEeXc8mjS2ZNtEOj9dP2rN7X0UtAVjGgdmwZvirpmVL/LRurT+3j9GuiBc7BLSWmMoCdcKwOcpphj+qYAQzGZ+5yFpSNd4JW6J9CN1khQ4tYAvRGZBiigQj5X2j94Rf18NlM4WuropW8ud7lLt5k=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=bW5oXf1A8T4bc8piB2kP7B4ydgYtXFmiLHyagJrHST8ekFccGS13foDSdYM2DYJU9tIdLE4YNFG4aojfEufqTd/cgyCmJPwXhNJuI16EnAe1X1v8FePFFggqZbcq0Ag192vwVxEzfDYB6YsWBOui0xHsr7gl933ORlvXkYxPgW8=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=GaHQAEOGP044RJCbjEtm48dr4CtREZ55TbqKL7f3/30=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797233913282561.3812762097763;
	Mon, 14 Dec 2026 13:08:33 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 07:38:25 +0000
Subject: [PATCH 2/2] scsi: ufs: qcom: Power down UFS during system suspend
 on Camano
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
Message-Id: <20261214-camano-ufs-v1-2-aed11c84f7ec@inferno0230.in>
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

On Camano the UFS PHY GDSC is turned off on every system suspend and the
PHY loses its register state, so exiting hibern8 on resume fails:

ufshcd-qcom 1d84000.ufshc: pwr ctrl cmd 0x18 with (MIBattribute 0x0, mode 0x0) failed, host upmcrs:0x5
ufshcd-qcom 1d84000.ufshc: ufshcd_uic_hibern8_exit: hibern8 exit failed. ret = 5
ufshcd-qcom 1d84000.ufshc: __ufshcd_wl_resume: hibern8 exit failed 5

Use the Milos driver data, which sets no_phy_retention, so the controller
and device are powered down during system suspend and the link is brought
up again on resume.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 drivers/ufs/host/ufs-qcom.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..5fa21c247b94 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -3059,6 +3059,7 @@ static const struct ufs_qcom_drvdata ufs_qcom_sa8255p_drvdata = {
 
 static const struct of_device_id ufs_qcom_of_match[] __maybe_unused = {
 	{ .compatible = "qcom,ufshc" },
+	{ .compatible = "qcom,camano-ufshc", .data = &ufs_qcom_milos_drvdata },
 	{ .compatible = "qcom,milos-ufshc", .data = &ufs_qcom_milos_drvdata },
 	{ .compatible = "qcom,sm8550-ufshc", .data = &ufs_qcom_sm8550_drvdata },
 	{ .compatible = "qcom,sm8650-ufshc", .data = &ufs_qcom_sm8550_drvdata },

-- 
2.56.1

