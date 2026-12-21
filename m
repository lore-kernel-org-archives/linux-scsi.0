Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864805;
	b=j73AYUHEfaiieBr7lem7hfdz+GzjEq172drctN2ITq9IG4hJ0NXMNEoKbnfAYcwCGThO
	 hWdm8zoBxVUpaqOC0ds9KD5REOmKI11ZyfS4IRHkodLLtTLJx0WWQe8/XDomp/YkRtSJy
	 VLSMCLTbMkUvvcicFz+V0vFmpyFOului4y/aEsPm5WYS46Zw02C/xw2V3eWxcT2rF38AN
	 dOLeQQe7AgckTeZr8JlRz1TiJS4A7wJHg+Dj0TtMDHJjgxrG+aZm0SraMNNiEpPu4Imyq
	 15w2Arh/9toV0TCmPRzk/Ga+J1Q+7IU7ekZSCUItH3S7WK/SNrj+erWuo8DM+CA7ikw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864805;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=W+f+G8lU1rBhq78t7JZYJCQxMciMQOwuqDR+4uhvN2k=;
	b=NQvgtphfVPapSPoicdVUPCpiW+S9ARoRHONCSwaARzgIIqDi/13pWQnNSfZuL0oK6n/U
	 K72qcBCVVP5MYhkKD9H6/TP2/adVu1qgecexdCV3yMZceFvnpU4mOWATBrtt7ABykAbqR
	 M85x2KqSI/gfJRIm/R1IYPAyaSDP47P/S0HLiq4ocOruT75OqFM64HV7sthmuaQiJ6Fox
	 zXd1j71xB3X3/1v8p8x2nyse7DRb1muRQyua6SIQZ6bSiNRuZZLsBjXgRZgTx2oJCbDfL
	 H6HZ3bGT0SjFjlPIbR8Ux/7V/ylmaELJ+47Du7oTFDKnsiQSbdNx2tgUXUy/Sl743Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SUSL/kuY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E564606A333;
	Mon, 21 Dec 2026 14:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUSL/kuY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84E1A1F000DA;
	Mon, 21 Dec 2026 14:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864804;
	bh=W+f+G8lU1rBhq78t7JZYJCQxMciMQOwuqDR+4uhvN2k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SUSL/kuYVhCjRqRA2PqVjp8cnVRqWUqf4Nr/OvAWJpFlut9jLodfJHUNR9psZsaJa
	 KUm0ZbA43xKCrO5KnFblX3+B/rvnkrP0tYmsrDvFnrOFFXZOl11HfWzgkBzljR8Qiv
	 cDkTkTC4E4okPpEP3v6v1f17hGJAbGfN7EH5GyGrNXhTLBti0Cs+LKjk4VhbjKse8c
	 iAkoNMU4qjoAyZ8rwPcxP4Q9d2vlbN0TYj35mzvY1MJusrdxJIdjtdYqNmiqZGjeBw
	 sXnkfRHXE2u0cHhztIkJJO4CqIsXWOg/gwS83DQFOkwj7WYoH2lNI3FWGubwtQbA3R
	 Wwc978laBT19g==
Date: Mon, 21 Dec 2026 20:23:16 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Bart Van Assche <bvanassche@acm.org>, 
	Nitin Rawat <quic_nitirawa@quicinc.com>, Can Guo <quic_cang@quicinc.com>, Vinod Koul <vkoul@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org
Subject: Re: [PATCH] scsi: ufs: qcom: Keep the PHY powered while the link is
 active
Message-ID: <ayk9DccAqDXZVont@debian>
References: <20261203104315.1658784-1-vladimir.zapolskiy@linaro.org>
 <ef7515ce-3b39-4b5d-afed-23e43f7403d4@linaro.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ef7515ce-3b39-4b5d-afed-23e43f7403d4@linaro.org>

On Fri, Dec 18, 2026 at 02:13:23AM +0200, Vladimir Zapolskiy wrote:
> Hi Mani.
> 
> On 12/3/26 12:43, Vladimir Zapolskiy wrote:
> > Since commit 77d2fa54a945 ("scsi: ufs: qcom : Refactor phy_power_on/off
> > calls"), ufs_qcom_setup_clocks() powers the PHY off whenever the host
> > clocks are turned off. With the PM levels that keep the link active
> > (rpm_lvl and spm_lvl 0 and 2), ufshcd_suspend() turns the clocks off
> > after the W-LUN suspended with the link still active, so the link is
> > lost. On SM8650 no request completes after the next resume until the
> > host is reset, and every access after a runtime suspend stalls for
> > 8 to 11 seconds.
> > 
> > Power the PHY off and on only when the link is not active, as it is
> > already done for the device reference clock.
> > 
> > Fixes: 77d2fa54a945 ("scsi: ufs: qcom : Refactor phy_power_on/off calls")
> > Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> 
> Did you have a chance to review the fix?
> 
> I believe it's a critical issue, which impacts practically all Qualcomm
> platforms with filesystems on UFS, and the problem is easily reproducible.
> 

Sorry for the delay, Vladimir.

This is quite an obvious bug. I suppose we are not testing all spm/rpm levels in
our internal testing. Will get it covered.

Thanks for the fix, btw!

- Mani

-- 
மணிவண்ணன் சதாசிவம்
