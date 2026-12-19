Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670843;
	b=nn3rTw3n7SlY1bnDG5RZ5BoFQgy8Pz4rA5pcnCNCE0CbApYStKoEeGv1zdRlJl0AyXZH
	 6v2rbIHRsW0bEPDEW7h78uO8FUxkzo0AUxYt+xcuJ+hzPVj2ablu1FvEMrm47GZgG1Kqi
	 vIAlxMdBWD2+6vtUIUMS6jCioE5AvqtZYBhCJv0BMwfPNKZ+5ZyjupY7OHtjH4IEEFBFm
	 cvaWZiN4lIjUZriLvh1ot7U/9ggE1o7uUe91YwVJs4LE/XoabOwy4A4MQ8SyG287ifLgi
	 MrQ/vgNVswS+lohX7ZCOO2bgVL+PcrLqFo0k5LDO+hdYHaujwXuNedlVQ51EXQ8mojA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670843;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=RbrAdxmRvkwB9lBdAL7KlRCM40RkIv7ThVVViR+5GWI=;
	b=FFw6mkiWkCVqYROYM25ljAmhOCZ7lt9/PCPlifLfuHrqTJYyWqDUeLiBP0XtAaKyet4p
	 i7x4n091M10718Rk0wjJuAO8izCP2DIYwpzpLjl9PYbrDQjre44hZq+f23v8a/C5ierb2
	 LS3aWVJtv8kkEn7ggOw3lU5x9jRY4IDglXbu/0mVEYFQuKDbA+mdJPZ7CliNbrouAdrym
	 knxvSDhxMwDv/g8WzBWnK4ZIV2EOfj3fRL4wbynGLPLukUUeXaP1hitg/a0260HzoEi81
	 U1xSEdguDliaaSi4AVhVapMpR6/Gc4+mSC6rqGoiMFTu1DVk2JMlbGoNO7rNacdZAxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vFF3vk6+;
	arc=none smtp.remote-ip=95.215.58.153
Received: from mta1.migadu.com (out-153.mta1.migadu.com [95.215.58.153])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12087606A332
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 09:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12087606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vFF3vk6+
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=IWfOKvJmUgeaoPlsi7t4EGt5TKVDRaWPCqcJ0xpSTWU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797670839; v=1; x=1798275639;
 b=vFF3vk6+bGnsLRT4DS9a/4ehCtbuSXwsH513M+XrfcSJgLT36SPmHxR2vnQb8EqKkPpU1w31
 hCsOAGMZcphPCOfkUBqxNsTCEH42a9OI5YveALIWHh7JHPw/1U2Pbbq9SLuQrQ9Q31ckKg6MDRj
 tFD6mrR9XBSI3gGgCo/fd5lw=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id f9c885a457e2a9de;
	Sat, 19 Dec 2026 09:00:39 +0000
X-Mizu-Trace-ID: f9c885a457e2a9de
X-Migadu-Flow: FLOW_OUT
Message-ID: <3444ce9b-940e-4cc5-9e47-b2d6d1d85192@linux.dev>
Date: Sat, 19 Dec 2026 09:00:38 +0000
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
Subject: Re: [PATCH v2] scsi: libsas: Bound the host name copy in manufacturer
 information
To: XinCheng Wang <26031212453@stu.xidian.edu.cn>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Jason Yan <yanaijie@huawei.com>, linux-scsi@vger.kernel.org,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>, Shuo Qin <23159100078@stu.xidian.edu.cn>
References: <179764674802.5948.15185438668387031531@stu.xidian.edu.cn>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <179764674802.5948.15185438668387031531@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 02:19, XinCheng Wang wrote:
> The SMP REPORT MANUFACTURER INFORMATION response copies eight bytes
> from the SCSI host template name. If the name is shorter than the
> vendor ID field, memcpy() can read past the end of the string, as
> reported by KASAN.
> 
> Limit the copy to the smaller of the name length and the field width.
> The response buffer is allocated with kzalloc(), so any unused bytes
> remain zero.
> 
> Fixes: b98e66fa0b68 ("[SCSI] libsas: add host SMP processing")
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: XinCheng Wang <26031212453@stu.xidian.edu.cn>

Reviewed-by: John Garry <john.garry@linux.dev>

> ---
> Changes in v2:
> - Use memcpy() with min(strlen(...), SAS_EXPANDER_VENDOR_ID_LEN)
>    instead of memcpy_and_pad() since resp_data is already zeroed,
>    as suggested by John Garry.
> 
> v1: https://lore.kernel.org/linux-scsi/179758374445.5948.6748716032853142323@stu.xidian.edu.cn/
> 
>   drivers/scsi/libsas/sas_host_smp.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/scsi/libsas/sas_host_smp.c b/drivers/scsi/libsas/sas_host_smp.c
> index 2ecb8535634c1558b53772423daaec75fe6ee247..a7c3f17980e0bed546a040ecba97cf5236ef4ed9 100644
> --- a/drivers/scsi/libsas/sas_host_smp.c
> +++ b/drivers/scsi/libsas/sas_host_smp.c
> @@ -268,7 +268,7 @@ void sas_smp_host_handler(struct bsg_job *job, struct Scsi_Host *shost)
>   	case SMP_REPORT_MANUF_INFO:
>   		resp_data[2] = SMP_RESP_FUNC_ACC;
>   		memcpy(resp_data + 12, shost->hostt->name,
> -		       SAS_EXPANDER_VENDOR_ID_LEN);
> +		       min(strlen(shost->hostt->name), SAS_EXPANDER_VENDOR_ID_LEN));
>   		memcpy(resp_data + 20, "libsas virt phy",
>   		       SAS_EXPANDER_PRODUCT_ID_LEN);
>   		reslen = 64;

