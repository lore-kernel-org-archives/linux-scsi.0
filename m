Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298079;
	b=wetkPuTzldfr0N0HHvAwbOen/jKA4/LunCiXLYgG1lf6aHoVuyF6yUPQvFYVq+WfJFdy
	 wr6S3Nl91SdKSqoRwZ/Qg+LgNkbymIXIvrUqTpNpRQv0eA251pz4IT8ZAvCfCmNU/lIyI
	 25cFBTqmZKM4U3dQIIMkLePmMEIFVZTC7F3XjG/AlgAhgYWZGvC6kz42UL9yoZ1+48cVD
	 Js0BrldHPSlempBvXgo1qjR4MM1iwIUnyewRXSkNYoRLWC6RHAL4oU0z+2EFZjire9Kq9
	 SgsIPRfpMMzF0IptG37IR86oNEWGTh8ioGal1fenlciX6Ib/1isQlfbu4XeDDzE0etg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yD4/5Buc7wNkH3wiMArf97DprJu8IAd6MD/Z2jkIeOw=;
	b=1QLxHdOpbH7cU+yq1ogosRAhmWTgyyWATadocNOhA+vsBO7nQ4UXB5kc2CZVvdB2SlO3
	 /J6jfhPdLyE4qQtUm50hYrYp6I3tBOCEMZ5kVn8x+NZ2bk5/FNXqgVWXy3SRyKnkHWtTp
	 nMbUQmXhJb0zh1zkcoo2rkRDH6ZNnrTr8xm2QmSuJBAIP16pUvoEpw7qEAMaYAGG/0vuC
	 faRBGiy8FTt24C0pR3LMYYVeWTEfgkm++ReU8LtrEFjCUPfE/13j4wPKmqp6bBGBvRZs2
	 Ihae/a99opHSJXw2EiX6f1z5kCIbznqHH+FJKuXEWlfd8xKFh635ro3lgoi7ruTewmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fCUWBOhz;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3349606A31A;
	Sat, 26 Dec 2026 15:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3349606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fCUWBOhz
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jxR3L1Rqfz1XM30r;
	Sat, 26 Dec 2026 15:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798298076; x=1800890077; bh=yD4/5Buc7wNkH3wiMArf97Dp
	rJu8IAd6MD/Z2jkIeOw=; b=fCUWBOhz+YY2GIgcE9RUtGLsJ3paUz/zRhyv1pqJ
	QdI6wp3oYOT79BpM2lzIJpLp+mxVI0o6T7orKAsbWETS4IOVP7QSPJmhkWWyGtwi
	Pls50UjHJV60+ocMDDxpTHd91XSjlrVL5YZqyB0ab1JhJcLrx+a4ZjU0eYl5I8qE
	voKCLyMhfgcRAuo0ZBNIaHFFmi7nsWYKtGpC7Wmw9oescXzx07sfCxBAB8F9FzKI
	2RtBpDsNGmNch2nywtDln/ArSgttRrNJRX9WwKDP1e9KCqfNvNFakhwgCMCk91p/
	5XsOk5YTBJoXraQI75eRnsu64dJJg7pVjp21vCnfGud89w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id OTIo_43MEYLf; Sat, 26 Dec 2026 15:14:36 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jxR3J0BkCz1XM30n;
	Sat, 26 Dec 2026 15:14:35 +0000 (UTC)
Message-ID: <858e4594-8135-4f42-9074-47d1aae08a1c@acm.org>
Date: Sat, 26 Dec 2026 07:14:35 -0800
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
Subject: Re: [PATCH] scsi: core: Include scsi_proto.h in scsi_dbg.h
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
 "Martin K . Petersen" <mkp@kernel.org>
Cc: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 Nayeon Kim <nayeoni.kim@samsung.com>, Bean Huo <beanhuo@micron.com>,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261226060940.1490945-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261226060940.1490945-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/25/26 10:09 PM, Shawn Guo wrote:
> diff --git a/include/scsi/scsi_dbg.h b/include/scsi/scsi_dbg.h
> index f21a5e3caca9..8ff47b636820 100644
> --- a/include/scsi/scsi_dbg.h
> +++ b/include/scsi/scsi_dbg.h
> @@ -2,6 +2,8 @@
>   #ifndef _SCSI_SCSI_DBG_H
>   #define _SCSI_SCSI_DBG_H
>   
> +#include <scsi/scsi_proto.h>
> +
>   struct scsi_cmnd;
>   struct scsi_device;
>   struct scsi_sense_hdr;

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
