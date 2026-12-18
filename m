Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581371;
	b=wsCFMmlwWMyBO3cAdfdtTzzjkUhZYWvPlA6yTUuhupUzbjs8zIjdFNuXx1/2BwcaOe6N
	 CfZv7WDYbDBdByzafIJmM6dwVd6aT+W9P6y5fe/7jcStNaMqB8V+eh2JNd+Vj5ZunElo8
	 g3pjIDfySTyUah7m0UQnqsVaDOvft/EWU2bZNOJV/PUtLXYqw/+qGSIEx65FDrCEDfwKB
	 w+UE1e2cAGcDPHeP/HTvdAj2fVQpiLi9RfVTQOl6MTpW9CFXk5RKqM3dx+Kd0bmNuiStl
	 3SQ9ZrDACm98Wr3n/kG2XKPa5S0eaQiRa1MeB6XlKiBXgI8O3vYAqwlBGLKqLGtBO7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581371;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=LCAyZ2rUeqm33V7sLzOOhE/36y/GAq3YJAzjZ9dkdk0=;
	b=sCsjZC7nNGLmFfyUiLQM9DGSo2zwsX/euNVdrlqlGzdeKdx1aTfFVTw7bXMLZ0Eq1JFm
	 EekT9LHZQWOZxJNPyLTLnP05biWa4++cIJ8b0ph5PMcQmr73Y6FTwEu7rXnOsUc8Rge+z
	 +GbB6Icc+H2sMoE6uuWujUlyCHWzjAfKetTRWXqm2WGltipBTxKRAd0RqDtbxZd6EgXNa
	 AcZgJMp/e1T2pMAus4CwX1ATVR4oKPsWD2YA2QgxhiViJJ+0n0SzU1zddkkdDHmBxNRzA
	 97a+gsaFHIj1YEqXxqAA8//lW1zXFzTctyUau3cWlD1fIXjSUrTSlbbX7tXgH1Craaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I38hjhCl;
	arc=none smtp.remote-ip=91.218.175.248
Received: from mta0.migadu.com (out-248.mta0.migadu.com [91.218.175.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E85606A332
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 08:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E85606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I38hjhCl
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TQQ86kBLaPF+ql4BrHZTc8O6cAf08yl4cTwm8D+su5U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797581369; v=1; x=1798186169;
 b=I38hjhClgkniGBA/a9jRCXgs2nsQ4Bu1lGn76Gb+Vf5I165ZsHNqEe+R2wXjsmGLUsT9f9uC
 aJ4mZmtIvwv4iXhlKnXElljYvVqLd8YOFQhX8VEDLlGznZfazyDGAW/kcPAIvLEzWfR/Bgqpn+6
 y7H4HpkUWVCYyzeD9LRzu6u8=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 3f1e96dc564f9041;
	Fri, 18 Dec 2026 08:09:29 +0000
X-Mizu-Trace-ID: 3f1e96dc564f9041
X-Migadu-Flow: FLOW_OUT
Message-ID: <97b1f273-81b9-4fdd-b36b-3bac40866ab2@linux.dev>
Date: Fri, 18 Dec 2026 08:09:28 +0000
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
Subject: Re: [PATCH] scsi: sd: Remove always true condition
To: Ethan Tidmore <ethantidmore06@gmail.com>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org
References: <20261218065014.60944-1-ethantidmore06@gmail.com>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <20261218065014.60944-1-ethantidmore06@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 06:50, Ethan Tidmore wrote:
> The condition (sdkp->index >= 0) is always going to be true because
> sdkp->index is an unsigned integer.
> 
> Smatch warning:
> drivers/scsi/sd.c:838 scsi_disk_release() warn:
> always true condition '(sdkp->index >= 0) => (0-u32max >= 0)'
> 
> Fixes: 61c0f60eeec85 ("scsi: sd: support multipath disk")
> Signed-off-by: Ethan Tidmore <ethantidmore06@gmail.com>
> ---
>   drivers/scsi/sd.c | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
> index 92e20b2d72c1..b8b80e49f243 100644
> --- a/drivers/scsi/sd.c
> +++ b/drivers/scsi/sd.c
> @@ -835,8 +835,7 @@ static void scsi_disk_release(struct device *dev)
>   {
>   	struct scsi_disk *sdkp = to_scsi_disk(dev);
>   
> -	if (sdkp->index >= 0)
> -		ida_free(&sd_index_ida, sdkp->index);
> +	ida_free(&sd_index_ida, sdkp->index);

A patch has already been posted for this.

>   	put_device(&sdkp->device->sdev_gendev);
>   	free_opal_dev(sdkp->opal_dev);
>   

