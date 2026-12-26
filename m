Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299503;
	b=XOMJ0e1bg8c0BnH98K/SQHWwwXydoT+aUTEmjVOczvuVLKDj6YBcbQtOiI7yyTJettFV
	 cptMb+mCZPssXtP5k7Fco1/hA6a6z1UK1Z8xk2mfk4tKA7Psb4ahWWIxhHv9Q7au0I+CW
	 2eADdSKcW+qa4hlbYhAE9ZMKzmt8/hoXkrIHYjbfq+y4ubsZ34T/rDIjzQwB4UHHAIuwZ
	 EBQy2ZtFjg05DsYkxeNaMEq1xLAEYe9zfN5F66ipu8uNCnLSuajbWOy4yySQdzVJbqQGZ
	 2QF78dEo2FbeqnTk1FC+fmWO7QgIjeqqXjx21asK+EdXNwvlN90yB7IE9oc1boyd1gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zwzDf5s71hcuJLdtYmY9dSMEa28J/8RDQN/dqvf4Pu8=;
	b=00ED9UR4pX8UEdkKjDY9I5RmcrmwHV6BrjhV3+ECzfkP59sc7+zfi0JPyX1sGdJr3Uc7
	 1jyOo320s9cfFNzHQ2Z6ElELqmNA7/aZ9ZfAlUeSYplZAXiNUu7WJIA1qih2+AgtC+ov/
	 kxeXC71jxtD1GInnuJgs3K+sGspAYzrjJ/GUeopAKtChLXFAdlzRNpyDzRo14glTNINAN
	 /CnGTztjH02UTzDkPHmEBCMq/o/hYbCgBuXTduB/IEtjGxQFXOmq+Zus3TYJkfTYG0yIY
	 V4ABxp7AzGDIDsU6M950yX3B/8MatvU2TSzwyx+e2zLa+MasOeTVTwKs01BbOlZgr8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=NQLVYelY;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B0C606A31A;
	Sat, 26 Dec 2026 15:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B0C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=NQLVYelY
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jxRZc5bFzzlfqB2;
	Sat, 26 Dec 2026 15:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798299493; x=1800891494; bh=zwzDf5s71hcuJLdtYmY9dSME
	a28J/8RDQN/dqvf4Pu8=; b=NQLVYelYOfMaGnx78awZ5qJlSI67+FUONK58YDlU
	/svCIiaKoOm9twIhu7Knc2fRbHhpFZ/2avzQkj5BpbaeNVCEL/CUmPJXdjxI/DpZ
	/vcclBMNHlslGaSSCUxaQW/8UBjg+SZ8glFy7ju4suWR1nZjnIejfB4qhcA+8+dJ
	hyGrdNo6uglGKL8ds9GW0IM28yTFwyNoX+V//xdKSh0H2dNOYDllLsL3fZkebdie
	MrNlaEvNoLL/T65z6OdhGomxXLJb5OocAzgXtGpsj5BI/Yf7oK7obDvBgYwmxFBC
	3oEC8XgoNn2Acz1cKvIwY3HbPA2kC2P93aANFtjCZzi+jQ==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id QBmzNILFqydj; Sat, 26 Dec 2026 15:38:13 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jxRZY0pD2zlfq9x;
	Sat, 26 Dec 2026 15:38:13 +0000 (UTC)
Message-ID: <d8ecd53a-c930-49ec-aaf7-86f2662b7a8d@acm.org>
Date: Sat, 26 Dec 2026 07:38:12 -0800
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
Subject: Re: [PATCH 03/15] scsi: ufs: core: mask MCQ IAG interrupt with quirk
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
 <20261226-blazer-ufs-v1-3-b40144510d55@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261226-blazer-ufs-v1-3-b40144510d55@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On 12/26/26 12:19 AM, Andr=C3=A9 Draszik wrote:
> ufshcd_mcq_make_queues_operational() masks only MCQ_CQ_EVENT_STATUS whe=
n
> UFSHCD_QUIRK_MCQ_BROKEN_INTR is set, leaving MCQ_IAG_EVENT_STATUS
> enabled on the legacy UFSHCI interrupt line.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
