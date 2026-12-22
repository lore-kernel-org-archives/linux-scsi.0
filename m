Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918129;
	b=CGRaWSCJL/kLbJ07/u5bTbIBFpEMwySta8lWmzdjyHg9hV1A2suvEK4y3NH6kHnbs+Be
	 zj562j4sOiTOEwLsePlqbsn5s2Nhb+Ku+gqO1QzN/CfKGnRvYqV3xVDf/oNBYomQVqkpT
	 aBzWP0TlbAf68mpAjCBmW+NOEJmv3m+oZBNyd42OvuE+IsCRkZVwjgFd0Budwdds3TOtL
	 fipS24u3NGtRsQGGMpaWdPa1cvj4bVCKqn3il9kUQhd8YSd7KLTv/gnyWuA2VhzcKmx8Z
	 2ePPSHwOdm2UL+jxIhcoBVS/VOesFpDsg58KyW10otpSZPZG/I9letcXE/aft5CP/yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918129;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=y0ygfBncyHAixkA49SCFQ8xVrarS/FUEXFwEtEoOGPY=;
	b=fVqWozIV3QB5ydbfooRL6pshFnp4bMsgNbbQRCSjK7uonkAItrkeQ7DGpKBikdW2Prdo
	 mcS1OG2HRProprd7JJJ8f2D6U29D7TAbSmx/SkBnCAZ6Cx5eu714Drodys8U6oQDRiBB+
	 vP9aZbP/ogCPDjvdoRCSLLP0qejTBdM9zeVcp5igimx3Aey5GqWvD6uDoO8vWlS9I6HSj
	 U2J5tF10H89U2K6PzGmfn++qQ8pX6htlkO2A26JG8x89cUEJSrO7T9kLOXd+Fo3S129Rh
	 Rbl88ozRXHa2QR68VuFe+lSE5YIWF17dsgzB7SZsfmjZiAM2XUuy7wZIeLUXIff/KeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qt6nHjqE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04102606A31A;
	Tue, 22 Dec 2026 05:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qt6nHjqE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FED31F000D9;
	Tue, 22 Dec 2026 05:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797918128;
	bh=y0ygfBncyHAixkA49SCFQ8xVrarS/FUEXFwEtEoOGPY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qt6nHjqEjVqQap2MROAz5kwl0tjO/86nNlZX/6MC61U2NpaKKh4b35aedLChQ32gr
	 XeBJJ40Im/TBzYiMebemihEgN1gNrgi7rJp0+Xo5Rhg58a0qPz7FfsEKDP0oiHzTv1
	 5036Mi2NdZmY3VzS4OHmUa7I4EaJNUBzsoOTeJZAeGilmvdUT0Vn41t4Oakvv7rqja
	 TTcToJn8xemvi58xHe+TnP0rCE9pCKZ3NkC3Hnk8a77VTNP2ZxuJsDb1iX2AQ0FWvL
	 trXLtjWxf2vuLktBVRFL4NPtlDS5+ZeAlwWx/2pb7kqpGj6mCYcDp9yxHn934Zuyjv
	 gwf4wzixK9MdA==
Date: Tue, 22 Dec 2026 11:12:00 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Erik Peterson <emcp@enser.io>
Cc: "Martin K. Petersen" <mkp@kernel.org>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: ufs: core: Stop reading
 dCurrentWriteBoosterBufferSize once it is unsupported
Message-ID: <ayoNQhvfUZ2wabzs@debian>
References: <20261221-b4-ufs-wb-v1-1-b1067b70486f@enser.io>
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
In-Reply-To: <20261221-b4-ufs-wb-v1-1-b1067b70486f@enser.io>

On Mon, Dec 21, 2026 at 07:45:59AM +0000, Erik Peterson wrote:
> With WriteBooster in "preserve user space" mode, ufshcd_wb_need_flush()
> reads dCurrentWriteBoosterBufferSize on every runtime suspend. Some
> devices do not implement this attribute. Since "scsi: ufs: core:
> Fast-abort unsupported Query IDNs" [1], ufshcd_query_attr() returns
> -EOPNOTSUPP for it, and every runtime suspend logs an error.
> 
> On a Samsung Galaxy Tab S7+ (wManufacturerID 0x01CE, wSpecVersion
> 0x0310, LU-dedicated WriteBooster) running next-20261218, this logged
> 240 errors in the first 28 minutes after boot:
> 
>   ufshcd-qcom 1d84000.ufshc: ufshcd_wb_curr_buff_threshold_check: dCurWriteBoosterBufferSize read failed -95
> 
> dAvailableWriteBoosterBufferSize and bWriteBoosterBufferLifeTimeEst
> read without error at the same index.
> 
> Remember that the attribute is unsupported, as
> ufshcd_set_timestamp_attr() does for the timestamp attribute. Log this
> once and return false without reading again. The failed read already
> returned false, so the flush decision does not change. Other errors are
> still logged.
> 
> [1] https://lore.kernel.org/r/20260911024319.1346706-2-stanleyjhu@google.com
> 
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.
> 

Above statement goes to the comments section (below ---)

> Signed-off-by: Erik Peterson <emcp@enser.io>

One nitpick below. Once that and above comment gets addressed,

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

> ---
> ---
>  drivers/ufs/core/ufshcd.c | 8 ++++++++
>  include/ufs/ufs.h         | 1 +
>  2 files changed, 9 insertions(+)
> 
> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index ff3a2bc49d86..07c200fa69fe 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -6567,10 +6567,18 @@ static bool ufshcd_wb_curr_buff_threshold_check(struct ufs_hba *hba,
>  	int ret;
>  	u8 index;
>  
> +	if (hba->dev_info.wb_cur_buf_unsupported)
> +		return false;
> +
>  	index = ufshcd_wb_get_query_index(hba);
>  	ret = ufshcd_query_attr_retry(hba, UPIU_QUERY_OPCODE_READ_ATTR,
>  					      QUERY_ATTR_IDN_CURR_WB_BUFF_SIZE,
>  					      index, 0, &cur_buf);
> +	if (ret == -EOPNOTSUPP) {
> +		dev_info(hba->dev, "dCurWriteBoosterBufferSize is not supported\n");
> +		hba->dev_info.wb_cur_buf_unsupported = true;
> +		return false;
> +	}

Will this be more cleaner?

        if (ret) {
                if (ret == -EOPNOTSUPP) {
                        dev_info(hba->dev, "dCurWriteBoosterBufferSize is not supported\n");
                        hba->dev_info.wb_cur_buf_unsupported = true;
                } else {
                        dev_err(hba->dev, "%s: dCurWriteBoosterBufferSize read failed %d\n",
                                __func__, ret);
                }

                return false;
        }

- Mani

-- 
மணிவண்ணன் சதாசிவம்
