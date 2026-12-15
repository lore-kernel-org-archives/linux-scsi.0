Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305061;
	b=EPmxP4AG2zCMiuDsZ0/m7piGRxhL68CDyulEeibyQD1mRM3qxHXJhwx6fEC0FSmHJEWt
	 m1y8EHGNYB+G8yq19k7ILNZ9b0eP8o4w4DNeyZtaF3O3LVx8DcuYHDK6ROlXyXqvdT4mR
	 H4XyygvMxZI66/SKaEGvOjgdhklrhZKlNLfXHPR1NAZa2AcFTxfcFQt7ftOhIDBwjIpQ5
	 K0DPf8lTWu0xwyqJbXf9jTjcftH3fqTzRoLckSp6a0u2y/VILziD5HwtjNUkMvY+iJpFi
	 5HUy24OjbOC3aAiC9HlhjGOqxbvRTN6so5iYeaFyv3xgETeiHaXf+Dq+s+hHVLD9vYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305061;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=tPRGfcT6kN6y8R4kSuIW+nwxUkuGeHfbMkQFzDCnad0=;
	b=1a3pZWYVYlfz0X7JYgcQqHxsJ8fEnLR7nz1qvBQdaz3So3h8t4c5NDCFeGJYhp1UOZIb
	 ImqCzvdd9U7d50BoYtLEcIE1FHQzRsKOKN3EZdvv+EY8QdATv1RltNq0ftjgdJadfKPoD
	 Mhy3IsjUy8vH8pMd0a6NRFBpm30gjoHJzxSlu9b2MzB6jnbFJU8PtrGJNU/TUFvO+L5DG
	 K9dGWae8XvZsqGmhBzopkKONPcuXRBRisGWB5ng8A9MmYOfUTIhM9IWY/77Hi+cAxxAKH
	 QbY4XawmV1LseEJpFBHx4GTzoap5nTfhtukj8r34fmGktmlTDKQqhgkkNgSuUV+9Q3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2cXinOa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1580606A31D;
	Tue, 15 Dec 2026 03:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2cXinOa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68C681F00936;
	Tue, 15 Dec 2026 03:24:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797305060;
	bh=tPRGfcT6kN6y8R4kSuIW+nwxUkuGeHfbMkQFzDCnad0=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=i2cXinOarFxEqFQalarsnymbtDEKqSCDksBobN1RzxM1TuaXIMEyyQm4KsPGgw2X6
	 XXUyEcrpo5pF0bNWSf0s8k1GZzhmz8ldVnQ2GdlfU/hZXQNXMQYFIm4spfz0eYMbrx
	 70xRXIQgJr59z88doNjz0O0H9R4F7COinnHWkWiEiKrzARXEjZoYBehkSRnEJtJBIr
	 iH4A1Zvtv9k70R09focNQDNOkXQBKdNv0VvMEfbsGVJvnMI3xCmix6APylMjTr0JmH
	 ZN0V3GgfoazkEAm0DeTiFTYdIpldU+KuebcRtCh+buyMhjbpVXFayBoD6nYlh7d8i1
	 rLOj4VKHzDuag==
To: Alex Guo <alexguo1023@gmail.com>
Cc: Hannes Reinecke <hare@suse.com>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  linux-scsi@vger.kernel.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: aic79xx: Free critical_sections in ahd_free()
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <179665825342.1185873.10052911793548071294@gmail.com>
Message-ID: <yq1zeu75iqu.fsf@mail.kernel.org>
References: <179665825342.1185873.10052911793548071294@gmail.com>
Date: Mon, 14 Dec 2026 22:24:19 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Alex,

> ahd_loadseq() duplicates the critical section table into
> ahd->critical_sections with kmemdup() whenever the sequencer program
> has critical sections. ahd_free(), the teardown routine, frees the
> name, the SEEPROM config, the saved stack and the softc itself, but
> never ahd->critical_sections. The only pointer to the buffer is lost
> with the softc.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
