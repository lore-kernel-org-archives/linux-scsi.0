Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527435;
	b=VJaR1VnCiLXoXZjNhkck+t9Ng4MRj/7o6OJwsHAXwC+4AWcQgxks2C0dEKVztoxc1KZA
	 rGcmuyNoNbJQtIdBtcNeQkL0CAxh0iveeHW/UzBoTnpt8p1vgBhG8d/T9E3atiZMBX1ku
	 JmBLrWbACGgh9HOg8qx5y0PaPd375RcwXqtDExSZZyn3WnVScJSUzSyg6YlcMDtpbtkoe
	 NITh754uH6r2jRYm2LEdGPoEftl8MtrMguLKS753Dyge9wKNyH6nIivKB23S+U0phNwov
	 NiGBFBxccd49qbMnZrn8VkBIDYbxWn9qBMMZCFav8FeWU6HzIHjLuFqavEeROyl/M7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=15Q3/yQ+KejGXEBnSezyj1I+wnBnBl7oRVh50z4qF04=;
	b=PggSY02+ujMaDpG6q4KGMQ02G259BoDXHU/NlTu0ss78oZGmz18dv4W1vo0piulHivKg
	 U7iHnDz1gWNqlpmj+VSZuQmIPmyOYYWolhGvw5V6wv1CHKgy2fA+RXCvjXX89saWJ9HAq
	 accKiTw5b/bg68MynXfR1GmrXs5vajrfKGzxFnbTLh4IAkKTIsTO/KTPsKE9lvxp7q3G1
	 dRZSB+bT1ATA216h9mKFSVAKknGwmwErfRdgHI0mcJJNcOs5DJa/AhqpAc8m/YAH3LaKi
	 vZLAG2yTI+ivj/4s8sIcU6OfEVCTjAuh2uxCG8uoHeZ1PrQ+n4vT67DWwIGUweAxLxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fhbg9ZQG;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C08606A323;
	Thu, 17 Dec 2026 17:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C08606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fhbg9ZQG
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jqy3H02WVz1XMFwj;
	Thu, 17 Dec 2026 17:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797527433; x=1800119434; bh=15Q3/yQ+KejGXEBnSezyj1I+
	wnBnBl7oRVh50z4qF04=; b=fhbg9ZQGUQGU6sHE4TdwJOdaNEkBEU36RXhFi8+L
	aK8JC0DgEQiHrSU368YWFQ3noG/Tb3hd66i219z2zejeZejIClu6HGows7O6s7fz
	8DtjHhcexKg5RZuXifs9/2H8c6XFK5T6PMLtJqIYUrIC2S7bpESG8Rfn8tIz1zQB
	y9ln8ZHhApZWpIlYdmpXPvJFLWuA6u22d7uO64u5+O9+XUroV5ZW7uHyPj9GIGGz
	qHsRl8WVP2WaTDL1APEfo6ttZ0Vrewof/04j47KiYtP3AwjBdkvXM0n+H3+W1nXN
	VN8ESbUVIssP3+oun61+T9hvv4T1vfIbB8LBMAoybbpo/w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id fBvSn3NqXjdx; Thu, 17 Dec 2026 17:10:33 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:1926:44f4:594:6e36] (unknown [104.135.182.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jqy3D6b1Gz1XLwWp;
	Thu, 17 Dec 2026 17:10:32 +0000 (UTC)
Message-ID: <a0942158-d2e3-4360-bdb1-0aee0cb75424@acm.org>
Date: Thu, 17 Dec 2026 09:10:31 -0800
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
Subject: Re: [PATCH v2 0/2] scsi: scsi_debug: Fix debugfs fail_reset UAF and
 missing .owner
To: luob87709@gmail.com,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Douglas Gilbert <dgilbert@interlog.com>, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261217033747.496-1-luob87709@gmail.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261217033747.496-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 7:37 PM, Bin Luo via B4 Relay wrote:
> This two-patch series fixes debugfs lifetime issues in scsi_debug:
> 
> - Patch 1 fixes the slab-use-after-free in the target fail_reset debugfs
>    handler by passing targetip directly as inode->i_private and accessing
>    targetip->reset_fail with READ_ONCE()/WRITE_ONCE().
> - Patch 2 sets .owner = THIS_MODULE on sdebug_error_fops,
>    sdebug_corrupt_fops, and sdebug_target_reset_fail_fops.
For the series:

Reviewed-by: Bart Van Assche <bvanassche@acm.org>

Thanks!

Bart.
