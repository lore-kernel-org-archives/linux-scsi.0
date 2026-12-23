Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798036608;
	b=tL1peHSBciNyDoBf5AwtNFKHHM+QX2FH5kDEfUQ1bx8ZxrOWb2C2a4ZyfvjFffuKDtRI
	 AALILWJFzgrNpa7R7tz+/nu+O3JUDl8lOjtN+FdWGZVUkBOEGHCOApe/2f49L/EpjFFA6
	 gKSKzodLTmnq4zjrujOzcARS3YK53NrJX1cYEAYVtM1lIhV4sd3d1KF1XwE9EINcUnoVd
	 sRJRlbIV71WjQeqyvm/M6hlvOMreS5uRnxwlolppxuK79y4354x1N6/KZUXxzhMXwfOMw
	 bhu8IsHWfM8Aeg81BgfIdHx685EeLbLT+dn5/ihOKQ49lS4yVLzrDB1KafgtinhyMnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036608;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=gnK0NvqlB3F4K6LYfyMEuWVq8/a4ZjVA8eeTPYwKQWY=;
	b=3hepWGccbq8C/9OCt4gcHwwP0UstnfGzl9QgYZeQdlR6dY6wi+j8aUXOhu5QXaBRZPRQ
	 vIILCkUkL4J3xBLb0zKfFENhJRndRgsuVqx1u20IJVc85a+zvmt7FcfPmeh4eJ7W4EKkr
	 VCkmSk46XNMnS0BEtt2lYIrcsH19jWVYsWIgDPiNGuN/rbCXroBbZT8GJXFt57fDuqPtT
	 Pwbs4lso4YNe+wurVLXpr1cvtg3E/sUIEv7rdQI6budD+StKnTPATkyt9AGP4KZXsinId
	 lJhs7B7md7nKTezS5pXCvUwofY0VrjK6k+nrYnfD8xrQoeL1KH861avcQqtJUgoF7gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iokpp.de;
	spf=none smtp.mailfrom=iokpp.de;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=i2GmJAoy;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=C+kII+Lc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424D5606A31A;
	Wed, 23 Dec 2026 14:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 424D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=iokpp.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=iokpp.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=i2GmJAoy;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=C+kII+Lc
ARC-Seal: i=1; a=rsa-sha256; t=1798036597; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=MR0rHr3XrZZ7JxusyV3VJzjzJWUWG8Jowb4t1obS7aheo1QIHj7ZUjqJW4/1fdSi1Y
    qLh3Ad2xwNudol7OOdIS7tz5v3SOWfmXPir8ehlJiWs86QMmmLMiBgOBsrsv35xqVkKN
    wleSv5z/oHyfnBV7+kgVz37vaVq40MbTG+QShsvvhVnwzhqtFuqC8GjYQ/tfOtONnmoC
    29Bny80IaLNJm0VKhn8z/ICBBWM7qty06oCQf0jWCJhmObXvlExLW/oQAvl9uoC0sNyo
    LoEnG9roE+SR7i+AasWA9B5QCKoeThCklarokEJv6a/rJkBfvu7w2+Y7Df+m2qFVVfW/
    a3qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798036597;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=gnK0NvqlB3F4K6LYfyMEuWVq8/a4ZjVA8eeTPYwKQWY=;
    b=nG/Ca69tsrkGBc+/ExGq224hPG0O/01ZLO7WQaSxtCWI9jfZZXhGPGfG92avHch9p1
    AfN0zQ5GeZm1JGZHVdDwuqPVC9qLPqQ7hMGZ73sLFBg4qg4jiWxHbvsADRgsWXdKG6+s
    P4SJfhwRwGuRLnegZt3ySwdqHgJRoNSuMB0o3kLiUpizpr5z5vyjemZZ7gpNRzmgJy1V
    VrhViEDLQpHzhUjLCYqTVbRIF5JLJcFJqcN8oW4KXm14tvNOw4/4JdgwQSnmSzZOPpmS
    dqydQbzSqMOF38DrvtjmWwJrfF3US1RuiAOl+rAd+9XKsHnXXvPuENPySdDr0ScaLGXE
    wcBw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798036597;
    s=strato-dkim-0002; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=gnK0NvqlB3F4K6LYfyMEuWVq8/a4ZjVA8eeTPYwKQWY=;
    b=i2GmJAoyFNeYFecrdfX6xuVzQwLP3ghMIYHONmxeQA9T+qfmSxpdxVxEsqLtFprufT
    aLumU66bm6GIiTx/8/Ns6mH/70xYyPHbLNIyVqvwxoa1nN519vRF71HfCMddLio1sr/p
    HPiBR2oy0MfOsV75Pj9LY5QNMFQG6fVbZAYcDty7/6szH9GZ8psT3VhBVB50EWnxQJbo
    OcbQCoOI7Vo62TJqW2O6g84YJBcHjmbmYj4WW/I21l+Ats/EP+Fkk2x1Wxm4uFePECum
    5bJ8G6/C06POkQoqg0L0c3nnRGFwSSoW6L6UnoT7Oru64eOlmdNKNvEQybwWWjZlOsgF
    Rgtg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798036597;
    s=strato-dkim-0003; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=gnK0NvqlB3F4K6LYfyMEuWVq8/a4ZjVA8eeTPYwKQWY=;
    b=C+kII+Lc8DWXrdGH/K/wnQbOgspQr3JrjyehK1Suj0lKcAYJcEILR0Q0K75rxeMl+L
    xnqO78SWMooLGu/pZ0CQ==
X-RZG-AUTH: ":LmkFe0i9dN8c2t4QQyGBB/NDXvjDB6pBSe9tgBDSDt0V0zNriHg+YfT0rGCRpN/hZ+cZcsVndC7nmFzmh6tv1YiDvNIfuwI="
Received: from p200300c58741ffce4d802c81d99c1328.dip0.t-ipconnect.de
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id z9cd5f2BNEab1JP
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Wed, 23 Dec 2026 15:36:37 +0100 (CET)
Message-ID: <d9c80e46cb122a1641e7f820cfa5fc31b37c719e.camel@iokpp.de>
Subject: Re: [PATCH] scsi: ufs: core: Stop reading
 dCurrentWriteBoosterBufferSize once it is unsupported
From: Bean Huo <beanhuo@iokpp.de>
To: emcp@enser.io, "Martin K. Petersen" <mkp@kernel.org>, "James E.J.
	Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche
 <bvanassche@acm.org>,  Bean Huo <beanhuo@micron.com>, Stanley Jhu
 <stanleyjhu@google.com>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 15:36:36 +0100
In-Reply-To: <20261221-b4-ufs-wb-v1-1-b1067b70486f@enser.io>
References: <20261221-b4-ufs-wb-v1-1-b1067b70486f@enser.io>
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

On Mon, 2026-12-21 at 07:45 +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
>=20
> With WriteBooster in "preserve user space" mode, ufshcd_wb_need_flush()
> reads dCurrentWriteBoosterBufferSize on every runtime suspend. Some
> devices do not implement this attribute. Since "scsi: ufs: core:
> Fast-abort unsupported Query IDNs" [1], ufshcd_query_attr() returns
> -EOPNOTSUPP for it, and every runtime suspend logs an error.
>=20
> On a Samsung Galaxy Tab S7+ (wManufacturerID 0x01CE, wSpecVersion
> 0x0310, LU-dedicated WriteBooster) running next-20261218, this logged
> 240 errors in the first 28 minutes after boot:
>=20

your device is UFS 3.1. WriteBooster was added in UFS 3.1, and this attribu=
te
came with it. so I think this device does not follow the spec. Normally we =
add a
quirk in ufs_fixups[] for such a device.

What is the model name of this UFS device, and do you know other devices wi=
th
the same problem? If it is only this one, I prefer a quirk. If there are mo=
re,
the runtime check is OK for me, but please explain why in the commit messag=
e.

That patch refered is already merged, so please use the commit id:

   d1fa5cea5dcd ("scsi: ufs: core: Fast-abort unsupported Query IDNs")

Kind regards,
Bean


