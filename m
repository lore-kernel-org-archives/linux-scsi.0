Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796163870;
	b=3KEPIjpPgXGj4eYv4PB7Yw3/MMkqp2kHB75aXnYkQcl8MTKr+CuFGUtCP4Tj24hq+e9N
	 3hfcdpmrT2js6nWIyKA4c4cTAvbe4aXp6Nglp3aQnDMMfYK3EMu09yDgOq84gd5Zd0Jol
	 XMHZ/T3S4NhPZnmfVkfxvZcRYpgYwjhTQvn4N+4W/xKb7iv74wlFC9h+7QPuxluS3qy3T
	 m/V2b3BkhlrCgMi2Tbn55etooSHA8kzzhITfeHUQafwgMztdS9BtaaMHmzoZsEYi2xrdU
	 qVVfHMQZDboC+0G+o2+ro2bPKC64N8iKkhoAse66ZyZ07vWJe8NoX/ibjSnWclj6OCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163870;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=pA1N6OSMT9RIQtWS6r8PUL9zN+w8uoNgxs7pczM2zTM=;
	b=JZs71+kR929mXxBtuRZiTlLS4JpuB5z9Jz2ps9xjBGtRqS52wxUhlTA6l0XLuwzpHHYL
	 T10vm+EwxYepxlO+T8p3CXZ3jLGPb0B02FA8RvsjBYIodMvp34SFAJ2PpGDq8TTeoAypN
	 UCFsQQ7dCWdXBqKsmA4zmfS5hxr4hegjb9EQrqctwIeszws8Ve/9cK41uUeAJzTCbMR8F
	 FUE+cDOL1tKcAuTE10Qk3rUrTB3WpokjGEf6XqofhSSBnajXO8jaEbrhgKZ/ewE8HqVn4
	 CCoijo2STkDLrgn7Ub517ZZUDAg4lmkvb98wiHYHfOeFpqZXPgcEFX5qyw3zygDayRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iokpp.de;
	spf=none smtp.mailfrom=iokpp.de;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=A+LCWio1;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Je9HtS5I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00090606A31A;
	Tue,  1 Dec 2026 22:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00090606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=iokpp.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=iokpp.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=A+LCWio1;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Je9HtS5I
ARC-Seal: i=1; a=rsa-sha256; t=1796163866; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Ysrg/pnzsgMtPgTXPHICe1VKJGpgKEMhFyxRApCXElU0e3Ffp4NksV7uvzFtUUc8nW
    37bdr1PiFJMN+GcyLW9O939WXWhZQLObYjKPciHafxJv8KFNDJ8+gNzP1naMmP4+LKYN
    siJlZC/G7IECH5Q///Hl2AUA+3C4gCGLShhPb0RJQSTrpj+uHU1+7L6lPDSDEDvT5z3b
    LjQXpKfpCB8DK5vbfIbwZwaYRZgONj4B5r0QK1AyM2wOol7eb2A6GpXaU5/hnjqg6/3O
    D52mB+XKY/xZmbVPVQ4sWFBo3XQK6xfue9hhRO+sZBGAMn/eCFxITkbE6NSkihOCmSQ8
    +F/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796163866;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=pA1N6OSMT9RIQtWS6r8PUL9zN+w8uoNgxs7pczM2zTM=;
    b=iovgvsfe42Dx/71Ee8rOG2VRa2icrCVDuD27TPMl0f24ghFwu7pcYPBOrxdb8QTIzJ
    I738Z93wYzw5SjSv4fN7uzsrqbyRkc2RfrSKUJF/GukA/9ZkCADPTTn9mzMXVg2faufm
    3GyVhk1CKWSJlhT/MxFzBuofJc+8GJwOfklLIKVrZE4ke+fL4MQalq+b6kCJclcGwi2/
    LYE3ZxlJA/gpTcSzkrndft6mw8l+5jU1MWTei5RoMXAEfSXDyHNckCURND+oKVBsnX1K
    G5auZ6U9GdwtCtbIPS2zHQJcZVQgMhK5BtQcyee9RWoMwsJbEaTIqtkGx3LkkJc8rgO2
    /6Gg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796163866;
    s=strato-dkim-0002; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=pA1N6OSMT9RIQtWS6r8PUL9zN+w8uoNgxs7pczM2zTM=;
    b=A+LCWio1oZSnGQjWYyFBsyNNiyUUSS8k/71g4+mA2Zn0H4NfFOI8Zs+Rgtu5tCU1Iv
    VlU9IJi2337VnKwBRcifIRsFWz/XD5m8nQrlDe2O3qeub6InPF3Ep7S494AGhIDcYB4v
    sjmSTrR8nY29zPWs/ksOaqSNmG395uMztB8vwdZDi+SiV53ARCO6yy2bWp6tU7QJoX2i
    /a6peOgoP9LIAbk61X35yqAYeAKk9Br1MU62GxaRZqL4ugNlz1ma4yIcrOvRKlmqevCF
    ukAo/P43kJxjpw9g0G1T4yBwiqSvn1YDTzQzrWN2NNDeEsNkHBEujE82dVPd7CW5Lpvq
    p36A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796163866;
    s=strato-dkim-0003; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=pA1N6OSMT9RIQtWS6r8PUL9zN+w8uoNgxs7pczM2zTM=;
    b=Je9HtS5Ikb1TSM0hM0FwgrrTgj+uM6NeC6sKK4wyerlRNeVFTuaW2vfQaYRA08VKCC
    gy+5SXHwxnFi/ony0GAQ==
X-RZG-AUTH: ":LmkFe0i9dN8c2t4QQyGBB/NDXvjDB6pBSe9tgBDSDt0V0zNriHg+YfT0rGaTpIu++O2HyyoWv89AKAzEkiYH2gtx62jN"
Received: from p200300c58723295852e3539aba750046.dip0.t-ipconnect.de
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id z831ad2B1MOPym9
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 23:24:25 +0100 (CET)
Message-ID: <2a48398173c750e44048547fe31e2d1ec017475e.camel@iokpp.de>
Subject: Re: [PATCH v3 2/4] scsi: ufs: Add UIC DEBUGSAVECONFIGTIME attribute
 and its field masks
From: Bean Huo <beanhuo@iokpp.de>
To: Kartik Rajput <kkartik@nvidia.com>, Alim Akhtar
 <alim.akhtar@samsung.com>,  Bart Van Assche <bvanassche@acm.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,  Conor
 Dooley <conor+dt@kernel.org>, Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
 <mkp@kernel.org>,  Philipp Zabel <p.zabel@pengutronix.de>, Bean Huo
 <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>
Cc: Thierry Reding <treding@nvidia.com>, Uwe =?ISO-8859-1?Q?Kleine-K=F6nig?=
	 <u.kleine-koenig@baylibre.com>, linux-scsi@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 23:24:25 +0100
In-Reply-To: <20261201-tegra264-ufs-v3-2-1d04d40388a4@nvidia.com>
References: <20261201-tegra264-ufs-v3-0-1d04d40388a4@nvidia.com>
	 <20261201-tegra264-ufs-v3-2-1d04d40388a4@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.44.4-0ubuntu2.1 
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-01 at 16:52 +0530, Kartik Rajput wrote:
> Add the UniPro vendor-specific save-config-time attribute and masks for
> the two fields within it:
>=20
> =C2=A0 VS_DEBUGSAVECONFIGTIME=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Save-co=
nfig-time attribute (0xD0A0)
> =C2=A0 VS_DEBUGSAVECONFIGTIME_TREF=C2=A0 Field masks within that attribut=
e, for
> =C2=A0 VS_DEBUGSAVECONFIGTIME_SCT=C2=A0=C2=A0 use with FIELD_PREP()

could you please explain what each field is, provide more info for these tw=
o:
for example:

    VS_DEBUGSAVECONFIGTIME_TREF  bits [4:2], <what this field means>
    VS_DEBUGSAVECONFIGTIME_SCT   bits [1:0], <what this field means>

kind regards,
Bean
