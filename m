Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797419007;
	b=Fm390YxLVInIIcL4z61oyXiJmDAbYIctHFWLDzgHRX274SVy4T70tQdzkRKOqe99xXiI
	 0Kuv8ujR3csQBJnCs5wRmv56YmJhsM8CnMzle+fDO8PD0mGUQ2BwX1EMoRcs8AD5/A5ut
	 p6550+rEYYey+KlcwSCKw1sEhunPdk8/hF6tG4qnYQDsgzJKtv6xpjCTa8eFhUZ7CsfvJ
	 ZK3zdNb1dlQ9obQogJFLSEH3D1KuAhXN9dkXNYWUN5QbfLOht6b3ZB049MiRjXuVYiGho
	 Rrj9xtlQwM1Bs+M7t6Po6FCTePkPVJvFtwq4H1TRzcnrDeQhY/R4XU3SOe2vXgqMqqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419007;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=BtTFlF87GzcKofHsgEScn8dvHOqG64RhW79qg1mztFM=;
	b=uqOciB3UxxfPvI+gtc6xMW3/FQBh5raclIxKP+rzjNaVVWv6LTd+Lb+qadjZXKgwoeWi
	 NFXBpszL6o3+QBEuoKTm4qiz3+depAcZciuhOcrDxf30r0rKExKLBAJalSoN2Dqv9DxH0
	 mZcOZ0h3T62Fs+zOeSOsL56c54D/InesHgnCFGhlGXDn/EDvoTBp0Be0Xp8jHnHEAMnqC
	 TpU8Ya1TCQmj8QGE4H7GcyrHEmroi4lQH/tavT9udLbmAyq0Ai7IWJGgnfmpCW5hGNnEM
	 sdXCb1+L8GbEaXc1LLty7ZpT5HGaJQpWoV9sISO4Lcb2uuHbVBYLZ7AH1yum3hDmUwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=S2AFilyF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67955606A31F;
	Wed, 16 Dec 2026 11:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67955606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=S2AFilyF
ARC-Seal: i=1; a=rsa-sha256; t=1797418959; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=QJIIRAmg8zvjEZgbTNWgxf4dSbDog/sV4pWB3gWYZj76JHRNDFIm3C3vwRyFqXQqD8Y6DYuLoWbgmZnlpfc0Hi0fYkPhXepMMzLwBMMMAKV26UyRj5RHCXTglo+ldsOMlEZJ1Iclmt1KjQFbe5DmbaMh8Gr9j2XUlFhWburxeCY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797418959; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=BtTFlF87GzcKofHsgEScn8dvHOqG64RhW79qg1mztFM=; 
	b=Fh+JhTOkoX9FJsUMKf0ReqpGcAbS3/pGRh2ZD+IhUNF+aBD0Z3QzDPygtjpg8RNf7isPimg2QAKzu8mlFdo8lsgw3g0pHG8qx2hWJP02AwyrrVVOxNmhSavFu85WU5hQ6PjsK4wUznAPeliUt9TYAYmKxRYKWeZRnkemsBxgJuA=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=S2AFilyFyEfWvTD+rYtpwjhY/EYJBOpAHvEJmNqgIkUD8HGNxi/ARZv6kAtuhoH+AEyvIB2n1FulAexEcjlG2M4XYT/0rpFz3Lo1U4wEjh3gM+dc5ASI6nm7elh+q1ylVbvrqrTcpFR7cXLGqFERMDmEiCFTGyvrcxoE2LdZVsA=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=BtTFlF87GzcKofHsgEScn8dvHOqG64RhW79qg1mztFM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797418957308726.8533179856855;
	Wed, 16 Dec 2026 16:32:37 +0530 (IST)
Date: Wed, 16 Dec 2026 11:02:28 +0000
From: Aditya Choudhury <mail@inferno0230.in>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] scsi: ufs: qcom: Power down UFS during system
 suspend on Camano
Message-ID: <ayJvhU-g1FPIN7P-@inferno0230.in>
References: <20261214-camano-ufs-v1-0-aed11c84f7ec@inferno0230.in>
 <20261214-camano-ufs-v1-2-aed11c84f7ec@inferno0230.in>
 <179741689972.18224.1713508800300043010.b4-reply@b4>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179741689972.18224.1713508800300043010.b4-reply@b4>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.380.65
X-ZohoMailClient: External

On Wed, Dec 16, 2026 at 11:28:19AM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-14 07:38 +0000, Aditya Choudhury wrote:
> > On Camano the UFS PHY GDSC is turned off on every system suspend and the
> > PHY loses its register state, so exiting hibern8 on resume fails:
> > 
> > ufshcd-qcom 1d84000.ufshc: pwr ctrl cmd 0x18 with (MIBattribute 0x0, mode 0x0) failed, host upmcrs:0x5
> > ufshcd-qcom 1d84000.ufshc: ufshcd_uic_hibern8_exit: hibern8 exit failed. ret = 5
> > ufshcd-qcom 1d84000.ufshc: __ufshcd_wl_resume: hibern8 exit failed 5
> > 
> > Use the Milos driver data, which sets no_phy_retention, so the controller
> > and device are powered down during system suspend and the link is brought
> > up again on resume.
> > 
> > Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> > ---
> >  drivers/ufs/host/ufs-qcom.c | 1 +
> >  1 file changed, 1 insertion(+)
> > 
> > diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> > index 6afb8498b8c2..5fa21c247b94 100644
> > --- a/drivers/ufs/host/ufs-qcom.c
> > +++ b/drivers/ufs/host/ufs-qcom.c
> > @@ -3059,6 +3059,7 @@ static const struct ufs_qcom_drvdata ufs_qcom_sa8255p_drvdata = {
> >  
> >  static const struct of_device_id ufs_qcom_of_match[] __maybe_unused = {
> >  	{ .compatible = "qcom,ufshc" },
> > +	{ .compatible = "qcom,camano-ufshc", .data = &ufs_qcom_milos_drvdata },
> 
> Heh, wait, your binding said it is not compatible with Milos. Confusing.
> Please write appropriate commit msgs for bindings patches explaining why
> something is or is not compatible. Writing bindings is very explicit
> about this.
> 

Yeah, my bad. It's compatible with Milos, I'll send a v2 
using qcom,milos-ufshc as the fallback and say so in the 
binding commit and drop this patch.

> Best regards,
> Krzysztof
> 
> -- 
> Krzysztof Kozlowski <krzk@kernel.org>

Best regards,
Aditya Choudhury

