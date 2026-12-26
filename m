Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302768;
	b=czONtomgeNtnc4RFrveKd5m+ussci+FYZy+P3m3L+vXtdP61hqfHQY174+G/FWqqQC49
	 ZZ59mGNavEjs25/KGaR5YN5dU78kacC+rsjhD5eHni1tnhvkDHkru1VsUaRMTIeZy9LGx
	 WeIAQgKiJhEDjktdtHOPTM5/8Q69f8jxp8BNJAK4BUyfWQqwWYd1VGJ5KSmtGLq6QOtx2
	 rExpzwwcG7AYll2/i0QBBFAZil0I3HFVVSoDCVjVGAIPrkRZgu9KHEPfZgKnQfSHr3oH/
	 XL4bnMbc3WpahGqtCv1CLW6+aA42ggAueDXdjFmHX5PIwkcsRL0C6PlXjW05JtTkDUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=k3HCyiSgcGAGCrTPX0djXHUkg99O9S/oIWzZcIr0DNc=;
	b=R56Ftv7WcGzvGY/CzBbWkPHlU8Zu7yNFptr1EED9tpWWGNlSm93oUvdXybyKGavYiEIN
	 SMdQQJcu9zdqruUqYCz1NhDAtU6hxhHB+GL7fIxZCnHuaduaXJ1VB0UepsAtJKGGdXATI
	 +b+cVPwI9EsICQltjSlqtnE7MiKC6tyBiWZOqcQrzkdUx0GBoGFXWsn+WuVzZytqFKXAm
	 VL2My6Hi+UWSK9YdX877qL9WGGzCfSbhQ9X8hSFKyhDliTPemtoXwOdjXggAKHs55VsIu
	 kdU7P7BF3/SwE5vEinV15z4TRLU5MOw/gCAUgTdxgHc9GF2ZkFdQO+sJt3MqVS3rWZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=DzWKHK9y;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87402606A31F;
	Sat, 26 Dec 2026 16:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87402606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=DzWKHK9y
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jxSnV6gLgzlfpMf;
	Sat, 26 Dec 2026 16:32:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798302763; x=1800894764; bh=k3HCyiSgcGAGCrTPX0djXHUk
	g99O9S/oIWzZcIr0DNc=; b=DzWKHK9ysCh8yahbyoBRncvSMRbMh+V1XMU5q5zZ
	s5uH487IALMemylMW5RUSzYGHjav2zocY4TkqMarxfleHhKUY99c3ZpZAMAuSiCX
	cGhDwWlmtiNxlOSqM/73Riu9DvlQfuljKfIY061iyPRaMkfVBNuU24ceNRs9vfQf
	PZTKpRuxBL6luTLlLN4i0AYnyXUDXY1vx7Sfrtcn64/UlKcfzUma3EQD0vhoHeRq
	CjvAu7wnTYJAyOfDkWHgbut0PwYWYggDF/MhNUnMZ4sGqe02L738IDLUBGx3cGF8
	QGs5chNAm/VxvHqDLEVodY7WetAI/pEhbQWS7PQ4lQmCwQ==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id zQmxd_3QbOLI; Sat, 26 Dec 2026 16:32:43 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jxSnQ5Zjqzlfq9x;
	Sat, 26 Dec 2026 16:32:42 +0000 (UTC)
Message-ID: <13d1e406-d1b0-4e7d-b7f7-697c54434062@acm.org>
Date: Sat, 26 Dec 2026 08:32:41 -0800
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
Subject: Re: [PATCH 06/15] scsi: ufs: core: add UFSHCD_QUIRK_SET_IID_TO_ONE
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
 <20261226-blazer-ufs-v1-6-b40144510d55@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261226-blazer-ufs-v1-6-b40144510d55@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On 12/26/26 12:19 AM, Andr=C3=A9 Draszik wrote:
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

For this and the other patches in this series, please check whether=20
authorship information is correct. This patch looks very similar to a
patch I uploaded myself to an Android kernel Gerrit server.

> +static inline u8 ufshcd_upiu_iid(const struct ufs_hba *hba)
> +{
> +	return (hba->quirks & UFSHCD_QUIRK_SET_IID_TO_ONE) ? 1 : 0;
> +}

Please remove the superfluous parentheses from the function body.

Thanks,

Bart.
