Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705215;
	b=GCs7jI0a1lRiEA81+SMnUAItJCUBLwvcKSCiVTzSOWxJeXqKRDHpBvOlgvT7Z7xAvS+Q
	 GjktZ+qG87gwm4jY1XUtxpXFn+fszFquj0TrU288bvkoPIpl3Mz249znKZUF5MwcbOyVz
	 ga4J7QQn2ZJLMxSlA/M/Ey5DCqbkedlcszOwoIhtdU8oJzVXj8Slev9cGtUMdY85Hz4t/
	 fMzpKvRjoev4TPc9/YmOwI9xbrZvO1vOiEtcQ24iYW0BJzdLd4HRMBuWBcv1WiR6il99i
	 8elFh6UuQoDCW6OPGC5TX+s0fx1lVkpf8Q1cAPkIR6jxSGXG5BNp5EFBLFkAYMUYtaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705215;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=KyIfkAKjq9TXs3aeTLW8AxP9cTzeU3T2s0/E03W9rPk=;
	b=lV5cKbRSRb8wiqumNLDCvLbVWFNo8UNYR4wAAaRwfcxD0EvF0niOSxWj1RqmNe8AzF7I
	 +Pj+ssWpgJk1OMo9df8dXoodgXy7PBZpna667iD0UzNpJGEAfO0rg7Je41OwfFQJofekn
	 goq79h7U4Cqp5XKkG2J76yUbu1WUvdxlwQQ/UIenQ6Vu+6smuuY5sKuJu23CVp+fNeOwB
	 vp7x6jM5C0xaFU4LuLMQknWTfAuBJIRS8tdeozwxcXAOmyhuBIuoKx+Y69GcfsWMV9nwC
	 LKn8Hb/awXLPXrcaQbBoTn+1HRRr7FNJLfTzLZd3ngCelHW41rL5XBO1qs2qiQ5ey0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gfjs7LQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480B8606A31F;
	Thu, 31 Dec 2026 08:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gfjs7LQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD2961F000DA;
	Thu, 31 Dec 2026 08:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705214;
	bh=KyIfkAKjq9TXs3aeTLW8AxP9cTzeU3T2s0/E03W9rPk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Gfjs7LQ1lPcEBg3We0xHZtimj5HTEsng4tF3JenXsiFD17tMZocetImQcIX3uY/Aq
	 ixvtEzruEwwQPb4qMdoLxmLoMSDYXMckCuBZX+VYD11oOubkhsGzReoU1aEDz0QEzu
	 xhnPDAUsopLD6qG0say3RlYyp9yiuEdM0bZyChQ3kYiPe3da6DUY0TPU3qerEu6IID
	 WIwMz3/XlEnnKiaQgh+KYmT8lstMcDHXjUUkSMQfwcQfuRGIpI0pS6vgaGo6gtj34q
	 f1i0fltTp4k1iidvJojoqPqnerGSzNID2ykg/5baITVrXBZjsLoxR7IQmxhpkf2zqy
	 7Xc+c4/4TC3Vg==
Date: Thu, 31 Dec 2026 09:20:10 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 02/15] scsi: ufs: dt-bindings: add google,lga-ufs
Message-ID: <20261231-silky-iguana-of-philosophy-0dfa40@quoll>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
 <20261230-blazer-ufs-v2-2-e7a333deffb9@linaro.org>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261230-blazer-ufs-v2-2-e7a333deffb9@linaro.org>

On Wed, Dec 30, 2026 at 10:43:07AM +0000, Andr=C3=A9 Draszik wrote:
> +
> +  limit-gear-rate:
> +    const: rate-b
> +
> +  limit-hs-gear:
> +    maximum: 5

Compatible implies these two above.

b4 diff fails here, tried with dependencies, without, etc., so tricky to
say why review was removed. I also did not find reason in the changelog.

Best regards,
Krzysztof

