Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459820;
	b=CRB9M0e8+tg9I+8vvItCsTyM5fHKhZgJDuong6mBC2IUtyZ4H6S8lmKqjQlucS4Iv8Oe
	 6TWHvl4aKdnpraf+saRRle5QzBhWi5v/btEfmGPbhE0JX7URhx1qUjA1lIN2zn+IE7DG9
	 TUgqYBUuslI9vRTcnXPKJSyrRM7FmClUpkusW4N8smi6aw2c2IdlQsZjWwI/ggkuTEpeh
	 HBOq1cpr34VCvs0VaSCVvEENc+lUGUpfqfdHQsB7Ldg4HTYUlvACQ5bI9kORODHHGB+Vi
	 QIWIja3elIEeaEde+kTLcPbn+58f2OM+8nvwf0zp5JFMFDlyCAgh9Muc+MyGpntQGDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459820;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PsEuYV7xj6Dnh9g3Jig1QgIJPl4XKXsHKB0PrEE8fxE=;
	b=sRsYOPxM6b6rWtCTLA08/dQFwXPYhFjHR+NRY+XkOIxrTTItkPn6eehofOq2JmYCEbMA
	 swnIDJABP9Yr8O54slwX6hRcLk65Vn6p1dSYZLcd5JTKNMjS2jL4lyE2Mb+fDL5nl7lkG
	 JAxYKjvp05UTEqiieyZEQxEvGhHZLEcoZWO9EAtEE/bUYO1WG4rPRHbJ3EqoNjg6lLL/X
	 YYIk56eFXA+1VOEXc2BkMOm4hBUv3KWx5itpCoPzzc2eRpB/yB/gazq7NmXc5xUJbM5me
	 0e+x2nescgbU2wTWH9qXOAfUkQcmCxclQ+ekVmFO1q8WBF0RNrtadqVzbvt3q4alDpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tc9Hm2FG;
	arc=none smtp.remote-ip=95.215.58.17
Received: from mta1.migadu.com (out-17.mta1.migadu.com [95.215.58.17])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C34D606A322
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 22:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C34D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tc9Hm2FG
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=d9Sj8uAnV5lFpE6KvG6FDr3f4WxG37n8US71t9fNIcw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797459818; v=1; x=1798064618;
 b=tc9Hm2FGmb4BjCAp2tvID2BKFQqPZf4EDI4zksk+YG3831fhjxT6eyEwSDpHNFNGXFARcm9i
 4N+SRtKzEeJZn7ksOK3TGGK+fR+ZoOHTu07hC+G2k025rYC+Qaxcr4uQAct1YeK8sjuv1Pu9Rja
 CebQ5zXTFKur2/4qtvPm+QYE=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 930fb135f70e9962;
	Wed, 16 Dec 2026 22:23:38 +0000
X-Mizu-Trace-ID: 930fb135f70e9962
X-Migadu-Flow: FLOW_OUT
Message-ID: <3be6fb30-5719-451e-b868-7ac7e46e9d60@linux.dev>
Date: Wed, 16 Dec 2026 22:23:36 +0000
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
Subject: Re: [PATCH] lib: Make LIBMULTIPATH invisible
To: Geert Uytterhoeven <geert@kernel.org>,
 "Martin K . Petersen" <mkp@kernel.org>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 Hannes Reinecke <hare@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 Geert Uytterhoeven <geert+renesas@glider.be>
References: <1e0a30d0d022221b407e7befd6b27bfdd7735ef1.1797412016.git.geert+renesas@glider.be>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <1e0a30d0d022221b407e7befd6b27bfdd7735ef1.1797412016.git.geert+renesas@glider.be>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 09:09, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> The multipath block driver library is used by SCSI multipath support.
> It is already auto-enabled when needed, so there is no need to make
> LIBMULTIPATH visible, unless when compile-testing.
> 
> While at it, change its summary from all-caps to normal capitalization.
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>

Reviewed-by: John Garry <john.garry@linux.dev>

> ---
>   lib/Kconfig | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/lib/Kconfig b/lib/Kconfig
> index 3580bab7c2b11134..591af15b42be23fe 100644
> --- a/lib/Kconfig
> +++ b/lib/Kconfig
> @@ -632,7 +632,7 @@ config MIN_HEAP
>   	bool
>   
>   config LIBMULTIPATH
> -	bool "MULTIPATH BLOCK DRIVER LIBRARY"
> +	bool "Multipath block driver library" if COMPILE_TEST
>   	depends on BLOCK
>   	help
>   	  If you say yes here then you get a multipath lib for block drivers

