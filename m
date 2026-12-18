Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552814;
	b=dEOI6abMxuu5Iuv+og6JwfbosIiRMmh371gQ2SvVhDfzQzvUIrRGKToJVbhKa21gBcB+
	 5JxqifSzykjUXex+xyVBsDFf00LvCRhcEXc2qc2Swlm3SQ1HimeD3c7cBCGPoToi+thUS
	 qCflLdxIAub9A+pVDOP9guQ237K9YscZEE1TwXGAnWLzKdct4yasIn7s6IqTp1z3EvR6Y
	 lp3f0/5+j9Fu2AjKNk53q5ZzpqKaoDa4+gYuc9X+MDBbIWhUHTcSMa9oo3o27BwhSSknl
	 PGNNtkNCS5aYY4N0sKL72S6y15FWOAh8/KBs7ZkPKhmXNHGPdDZrs2Vpq5grv58ZkVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kFqEcG7S8fy5k0HizEEOsbG8Vzs+gguA+Z4N0oWV+W8=;
	b=kNPM5W42fEdWzv1PwiZ15YfAbFSVPpiJoTShV/yiLWK9/QB9Q70XXywQogjOviDxMzrH
	 XM4O6gDCT7EjThzy82QFlf3VISZI6pr2+Dx1KMA8WlbATz6XrXLvnBcwZ0iaKWfYxzzSs
	 ZEQy8oZ+Rc9Zf/7bb0cqWwMC8Dee1pc2chFpqHMDz0ja1/aw0+t7oEkadJa3TCrGgC9lq
	 LbLQAvKSNhoeSSqOGPFqiHbB/SaRLarpbUr3Pv6/tv+Bh8MIEf2BTRJmfE7ppZ01GKnLg
	 3NGKmbCn+T+cNUX80n9ndTnK2aPw3Fj1T7UMStjzpQSCHgsOXj7LBa6/zFTYNFWRx3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="y6aQ6/be";
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724A1606A31D
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 00:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 724A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=y6aQ6/be
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3bcf69954ebso111951fa.0
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 16:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797552813; x=1798157613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kFqEcG7S8fy5k0HizEEOsbG8Vzs+gguA+Z4N0oWV+W8=;
        b=y6aQ6/bekOFhXOGM9YrYXt6fW2Fo1kCUbnS4okXwcxwg/9fuPF1ZkLA29QlMo04HkE
         TEGe3exXintpeRjYJuLqR4ITcb0Y/8TTyl1MDw5dMVHjJxd+IdrITdj2SI2QJbkfYiGc
         VkL7F31APHrf6Ydk6efC+oEw65Z2VT8+ZAbyKxZyk1wzdvqyLB7wfOuKnvDyneixixCQ
         pEMFQ/9eskUR6nvgmdPoRS4W+nUnilOHQGiz4Zvi+r8pCK93bs1y8UVUo/POWzQcV1d6
         LfOEI5wJkQeCWDV8nzHtaF7KIBXKiAKxD0Zw6C59TRaOaaQOCUxyhJYtftBLNgkJKQTG
         iC6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797552813; x=1798157613;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kFqEcG7S8fy5k0HizEEOsbG8Vzs+gguA+Z4N0oWV+W8=;
        b=AlJnXMNZBodq1+9T5I7UuqEJOvcFM2+x8DGTVDTQaomH9QtzrywVk9nWMNL2BFCvRR
         D64j9+GGeNiDBhbQzs9DCChAVv+z+6xpwlPpTDtuLYjbKdkLlvkdL/yYC9DKoSkwVRaG
         BELKHqcPsjBV3uv8db6hbDtAR1IPaE0ZpgEDtLaEtp1FBkKdTSsDZeLTSZW7JpuG4Lrh
         NXCx1TEMNfdJVjy8QvbISxRFdJ9MLSjhkl/gMONev7sVfBORJkTSKC5268JRYZOEpl2z
         apF8G8sdsDYgbh8r8YjIaddDzc8CXN983dPrzhRr7/Tae2III/rVUHnmQlMHshw6dlg4
         9AuQ==
X-Forwarded-Encrypted: i=1; AL+hErHP5b3FUVe9+DTteAENNnE85sBsnfyCSGAEEAMb9tFwkXN4yxqCj+zp08vEwluAYmeqrokpZ+6WrZdz@vger.kernel.org
X-Gm-Message-State: AB4q+uExuU40HT1mlyw00e08nbz0m4KSUNBzQ914epyRYZWa6FT4Y8QO
	Sc5B1h3SpQ3YT9fqEXdbvcPXbGvQanvKVG7TxKUUal2rZFibKnlSDPhkfpw3bX3E5+s=
X-Gm-Gg: AZFdTZdRTr3aKWFwqTc30pBTQ+mvYLPeCRfaIWUJTRyHD12fP3KHRUQy+TfkbcEBqbh
	ijA9Gu0nvd+gS7ZgT4IA6o5Cub6Cg6wUgkNt0b8uNiiGhBexsysm+nLWmrZi8bmQWefF47+O4/q
	4OyLA5QWrwQWW4YIFE63l9iT02ceUdt9Gi1RfeRhCLXCfHsEJZuASUJuwL/Tdmw//nBQY3Zx/Q6
	T0mukRt9aJzvNIo+P7OxHNo7RDiNMZ1BfcWPb2rBn2vgZzlQ5w5xFrhvFXLe1fL1zd+NwUrgFTI
	rfh5SZ0pAfBLWGHcrqZ7XbzbETMcdIBCi+TobfBTWC4JRW1ceT6KeH688SrqtIIwYzUgGx/ywkz
	ooRPryjXCsj4nY024M0Cni1MJflWzeAy4s5hEQmdtDlr9OW8oopZwXuQWXgIYKTQ0uBoCBEDj4C
	Z+JdBpgyf7SvrFPCdeM0Qh3abIbJMC663u8nWcyyZLK9G/MtDsXZB2LLrBGolIziDAEjHQY8iOh
	NII41lA2nMDEwdqpcnN87/QZOzfVRaULSzirqnXH4N+110oTSMJ0zPdkNTTmJjfgMwKq5AxfNwm
	7pjE1MB1HLpMK/t3KALUU3/j6rdyX/ERhGD74E3iXkief9LvTb3JehHo0Wx4Z3ezR+fUBcHZDRi
	11JpvjqDe/iS3NjKYdWm3/szc8p0p9sxldEK8oJCZ6s/iZx6liw==
X-Received: by 2002:a05:6512:6188:b0:5bf:ce24:38c8 with SMTP id 2adb3069b0e04-5c55aefb743mr1018790e87.4.1797552812575;
        Thu, 17 Dec 2026 16:13:32 -0800 (PST)
Received: from [192.168.1.102] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56bdff3c5sm116560e87.34.2026.12.17.16.13.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 16:13:32 -0800 (PST)
Message-ID: <ef7515ce-3b39-4b5d-afed-23e43f7403d4@linaro.org>
Date: Fri, 18 Dec 2026 02:13:23 +0200
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] scsi: ufs: qcom: Keep the PHY powered while the link is
 active
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>,
 Nitin Rawat <quic_nitirawa@quicinc.com>, Can Guo <quic_cang@quicinc.com>,
 Vinod Koul <vkoul@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-scsi@vger.kernel.org
References: <20261203104315.1658784-1-vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261203104315.1658784-1-vladimir.zapolskiy@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Mani.

On 12/3/26 12:43, Vladimir Zapolskiy wrote:
> Since commit 77d2fa54a945 ("scsi: ufs: qcom : Refactor phy_power_on/off
> calls"), ufs_qcom_setup_clocks() powers the PHY off whenever the host
> clocks are turned off. With the PM levels that keep the link active
> (rpm_lvl and spm_lvl 0 and 2), ufshcd_suspend() turns the clocks off
> after the W-LUN suspended with the link still active, so the link is
> lost. On SM8650 no request completes after the next resume until the
> host is reset, and every access after a runtime suspend stalls for
> 8 to 11 seconds.
> 
> Power the PHY off and on only when the link is not active, as it is
> already done for the device reference clock.
> 
> Fixes: 77d2fa54a945 ("scsi: ufs: qcom : Refactor phy_power_on/off calls")
> Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

Did you have a chance to review the fix?

I believe it's a critical issue, which impacts practically all Qualcomm
platforms with filesystems on UFS, and the problem is easily reproducible.

> ---
>   drivers/ufs/host/ufs-qcom.c | 20 +++++++++++---------
>   1 file changed, 11 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 6afb8498b8c2..cdde7a363d64 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c
> @@ -1499,21 +1499,23 @@ static int ufs_qcom_setup_clocks(struct ufs_hba *hba, bool on,
>   			if (!ufs_qcom_is_link_active(hba)) {
>   				/* disable device ref_clk */
>   				ufs_qcom_dev_ref_clk_ctrl(host, false);
> -			}
>   
> -			err = phy_power_off(phy);
> -			if (err) {
> -				dev_err(hba->dev, "phy power off failed, ret=%d\n", err);
> -				return err;
> +				err = phy_power_off(phy);
> +				if (err) {
> +					dev_err(hba->dev, "phy power off failed, ret=%d\n", err);
> +					return err;
> +				}
>   			}
>   		}
>   		break;
>   	case POST_CHANGE:
>   		if (on) {
> -			err = phy_power_on(phy);
> -			if (err) {
> -				dev_err(hba->dev, "phy power on failed, ret = %d\n", err);
> -				return err;
> +			if (!ufs_qcom_is_link_active(hba)) {
> +				err = phy_power_on(phy);
> +				if (err) {
> +					dev_err(hba->dev, "phy power on failed, ret = %d\n", err);
> +					return err;
> +				}
>   			}
>   
>   			/* enable the device ref clock for HS mode*/

-- 
Best wishes,
Vladimir
