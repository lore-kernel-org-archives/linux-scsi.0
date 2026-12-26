Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301890;
	b=oaCQ4hxWIrym8oL0tadLqkYd8seYS1hOkxIOUEJAOldXr3QRzff6T1OR8bOjFLaY8eC5
	 VnAQFxlGaznQUGGnPP8KNlCuGfheNJScjV1LGtuC0gvtz7qqhao1M6jHZkgrnBTuM5nYv
	 oAlI64N/VpMrSOfvo61xVu7cdO9WRVnLlzFxmyXAuZFjYVsYMKrU0q7dJchInx50vNv0r
	 QW9cYB+Pq/RsGo5j269sXBZYSKGXdF5p38Pabb293Hj4PgCpBa6/2Y8ZB3AlAndA0axSG
	 pmfILcPdCvoTWidVYdIXhziE9dPPpGzn9GwreTSQ876zz1NgOuh7Ih5he8nI8ZUIgLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AoJ5R+ViHaCfIek6t49JKtZFMV2Uy94efBL6aLY/csI=;
	b=iWvM1BYJYEzafkCfPjU/MDQgoBiJa6vf8yJqmZcXesllAGz4FHBeQu/1gWZ0sUnzdJT8
	 03hxIdZTtDGSedSALJJlvBiudTkmuVWbtagaSzmehNHDLgEQ8BdTDlMi+nbM6eiTVGqZl
	 QCiHHcDwl9r0TO1ELsQRWj00VsK/r1ELaUtjx5a7xNEYS2QJ2sWQyF1eU37lfqO8emvC0
	 TxBGpd5IVaAH7MUYXxO1K1Rt6Dkqt2B7XPbSFBB6ViMOugvv1YsInM70FWJo9x4alxdni
	 MtAZ9euoukqzTp782lQOGwAWjkF+hq4PklkbLs1P/yVr/t/yqOumSVsy8BqLnAld/Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=b8STuJt0;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63B3606A31F;
	Sat, 26 Dec 2026 16:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=b8STuJt0
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jxSSd1YDKz1XM30r;
	Sat, 26 Dec 2026 16:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798301885; x=1800893886; bh=AoJ5R+ViHaCfIek6t49JKtZF
	MV2Uy94efBL6aLY/csI=; b=b8STuJt0rj2WsoetmzIkBHkc1p9UCM9DPhWduwwQ
	glP6F2+ao+Murw8ASlN7wqtKIVuwEzNETRh8G0RxOtT5NLogfe1MkPtL3wME/br9
	p75PQafF+85SSPzh/niWAkHWP7zUW3DXCKN3cevZ+870umwkjz0rWFoKcl/B/b4A
	c6xRwOOb2kIF8jHfy7Kgkc9IehijaPRIX4OKlBQ3V1jQeIyS3V/r8FraKFhWFN3M
	6QrK0DMkrI3IWfXLhkwsKtYutp2KZisGkn7uK7JbtGRKVRoa357c5nh3a2HAchHR
	Ty6eUzudBaVhe8p/RU5sc2vjmFz5RDbDaue1lDpP0TLUBQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id kQHrCSORA3Ku; Sat, 26 Dec 2026 16:18:05 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jxSSY07hXz1XM30n;
	Sat, 26 Dec 2026 16:18:04 +0000 (UTC)
Message-ID: <2fc2e06b-c4c1-42ac-ac11-38f07bbe60b2@acm.org>
Date: Sat, 26 Dec 2026 08:18:03 -0800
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
Subject: Re: [PATCH 04/15] scsi: ufs: core: export MCQ IAG register helpers
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-4-b40144510d55@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261226-blazer-ufs-v1-4-b40144510d55@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On 12/26/26 12:19 AM, Andr=C3=A9 Draszik wrote:
> ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr() are kept
> private to ufshcd-core and ufshci.h does not define the UFSHCI 4.0
> CQxCFG register (offset 0x34) or its IAG assignment fields, forcing
> modular host drivers that wire per-queue interrupt aggregation groups
> to duplicate those definitions and MMIO helpers.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
