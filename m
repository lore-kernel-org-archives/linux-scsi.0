Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.126.93.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120281;
	b=S7FBCiT8u101nkSB91yGiYt+2LeVk4VB0GaZy6sFDtBkEKoURrI7ju3LzxH39NeHdvxu
	 vSFZi+PpCya/Qj+UMxF/0n0FghVtTQphH+etOw7CHIzEusCNVoAU7hT+x/veEemEoDCCu
	 5Tz1XaQlYXTkH6X2hkW19Pqm14wxTYMpZRBPi7ZhLGUGS9eDgZtN39von1Lu2sLBGKcg8
	 9LU2d+jqmJtlEUW6P7J+6CnB/8XLjsusLl9wPbHvrEYMeW90ktAb8NTmf+HMQUuI1aG70
	 lSXgnW8MRwBHnVYDa+kndT54sydtMuUuFMdyzv/AoK7X5AUdQX5FW2ThdtZANiT1Q7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120281;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=rMFcfifLptfgEKNr0U2nmdByycwdPpNnOM+RZg8wXxU=;
	b=HfXjPWtSRjAbdELGsPLtK/506AzbkKvFe+Jtw4fmYysKxBe+XlS9kbOwk9MCNikSGbW1
	 pfpcIthPi1zhgMNytz12EQLjIGUeanOXIV2GrLnUw0AvyZcerGak4TuMF3GkNbAVtsnJ7
	 sCV9WInxuGhr3jw3oIhHd7q3VviQklYm0+Sse9n5OYF6ZCUX7lURoSTPb8sQE6YY0KO/8
	 u9cS5BI1XEr3t/YZ9Mww/4/m3WUE8T3viHScy5pxc7EHMckuhMlkfha0zm3qDg5XtVpaN
	 6WFxGqwmNunH4wWKqTU5j0++vPsVu29kHkt4QUPMFKIwgR8tKoXzyAEq+nH9raJ3x+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=EoEYrz+r;
	arc=none smtp.remote-ip=103.126.93.136
Received: from mail-m93136.xmail.ntesmail.com (mail-m93136.xmail.ntesmail.com [103.126.93.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA73606A31A;
	Thu, 24 Dec 2026 13:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=EoEYrz+r
Received: from [10.0.66.4] (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7223f0719;
	Thu, 24 Dec 2026 21:51:07 +0800 (GMT+08:00)
Message-ID: <ab03d6f9-831b-4fe7-9c80-637a0f5d49c8@leap-io-kernel.com>
Date: Thu, 24 Dec 2026 21:51:05 +0800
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
Subject: Re: [PATCH] scsi: leapraid: fix incorrect dev_hdl logging
To: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>,
 "Martin K . Petersen" <mkp@kernel.org>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Hannes Reinecke <hare@kernel.org>, Damien Le Moal <dlemoal@kernel.org>,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204170642.290027-1-hmjm081106@gmail.com>
From: Dongdong Hao <doubled@leap-io-kernel.com>
In-Reply-To: <20261204170642.290027-1-hmjm081106@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a851deda03aekunmb947e87c517fb1
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSkpMVh4YQ09PGEpCTk5PQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVQk
	JJTkpVSktLVUpCS0JZBg++
DKIM-Signature: a=rsa-sha256;
	b=EoEYrz+r05S6X12Cz/pnsLQlo9yXmKl9FpOg5T1X5W4JIIkVgyvglooIiawwF9ZydTlkygebTLPUj7sR32j4j0qsnMrWJ/ZWjWoyJVMLcXkYK49TdXM4nLGYbxLrYSsNsQVejfprzRi5bCNBgwdKmhhEVlG0KSQ8+wHpbYbjGdPeFj2NG9oRBcdHwm6UydqvLcPY5YPjbb5VICKWamIWx5n5c+SQCYkrk7En/n8sQIQZLXxlJuc1/pwS3HJqefN4aoLWEowuC6K2pxnq2DugXelhOm/SasOS5llcS+R9d4HbzoVCRSF/eGmvRL9n12SttUrGV2XVh2d3Dr2fTq+TBQ==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=rMFcfifLptfgEKNr0U2nmdByycwdPpNnOM+RZg8wXxU=;
	h=date:mime-version:subject:message-id:from;

在 2026/12/5 1:06, Hezekiah Mogere Joseph Mayaka 写道:
> dev_hdl is __le16 but is passed to dev_info() without conversion, so
> big-endian systems log the wrong handle. Device operation is not
> affected.
> 
> Print the local hdl variable instead, which already holds the
> converted value.
> 
> Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
> Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
> ---
>  drivers/scsi/leapraid/leapraid_func.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
> index 573bccf1a4ce..9547f970a756 100644
> --- a/drivers/scsi/leapraid/leapraid_func.c
> +++ b/drivers/scsi/leapraid/leapraid_func.c
> @@ -4886,7 +4886,7 @@ static void leapraid_scan_vol_after_reset(struct leapraid_adapter *adapter)
>  			leapraid_sas_volume_add(adapter, &evt_data);
>  			dev_info(&adapter->pdev->dev,
>  				 "add volume: hdl=0x%04x\n",
> -				 vol_p1->dev_hdl);
> +				 hdl);
>  		}
>  	}
>  

Hi Hezekiah,

Thanks for the patch. The fix looks good to me.

Your patch prompted us to take a closer look at endianness
handling in the leapraid driver, and we found several other
related issues.

We are preparing a patch series to address these issues and
would like to include your patch in the series.

Thanks again for your contribution.

Best regards,
Dongdong
