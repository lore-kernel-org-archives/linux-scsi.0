Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796729154;
	b=hLKASb76kArN+saSMNtB402zKloP3TB5+xh6awfEdBMPG1M+nIDgaP3UjNtudwxIaK2P
	 PmvVZD6VQYZ4G1aumMxtzLclr1XDYm1KB57ttP4XSFhFm0qWEVqHgYTApK5c/m9Rc3gEf
	 KDByfWD3vM/+rj3ppfYpJxSGHnqFqAyjNtGqUR2zFr7yCpSrKSvOo+iPdzCku+JPRm/Vc
	 G9aKrUJjM7RX0bT5KzbH/rKjQQldFQiZiotPO9M/UOrzKW5Ffz9dAFLy2RG8eJyw8XCEY
	 gf0/h4lLBe1ngPKGZpdfhamePMWSwVlOKHeBwvWy54PLxpwrNyTmaZCkKPNTQ+6GNyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729154;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=J1pz+f1m1krm1MFkcIIovsZCwIlgqnxQ5fpr4Ncvot8=;
	b=XdTPA4UConQqf1VmVOi4EFc08zHIVrSIbBaERSHcYK1UvqCRsBay1IceAZu8zGsmIA/c
	 PWboZWyw3NxRCjA4QPE0ly8T40IQpKT9x1Q80bERbkxwsv4WtzlgvtmDzeSPkaHYbu7jY
	 3mMchvamNQiqvWeLxG9W07NvQWkJ49I4kAiRGWUuGnavQ7yFhvB4nh4D+GlkjPY8xTQaR
	 KqDynYcZ335MkC0XRveimnPIw6GtwNl4wxFu+8q07qFNNWHTMy9ryWI9OOG6xFWuSPhzz
	 lP06boBqTtJyqMHvpDFoshlaklcGMIuDquMglWB8t1CApVmoCBIgg0I1I6HeH5qJtgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iokpp.de;
	spf=none smtp.mailfrom=iokpp.de;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=cSkhnvTB;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=2IFHafJe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116E9606A31D;
	Tue,  8 Dec 2026 11:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 116E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=iokpp.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=iokpp.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=cSkhnvTB;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=2IFHafJe
ARC-Seal: i=1; a=rsa-sha256; t=1796729122; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=hyLPQ0moffA3pmnnruDbI5cGrR7+uJ9MH4JyNSN2wztq9eKEPcxCyC/Ze3mQLaEawg
    7zOQRlQAbvlawKNVwGiCh8heSnQs0RkrcQDc+uZmm5TYcOCHO8Tg77Sgf1PuNItoxEHY
    yoXK8Lb9jfpdFXozWb59eHEwMRhAKTmnrkrSV8TJrSPLeubiaOVDc0bhAQSV4iB+12HY
    D3Rtq1I9njYl9cz01GzIrYLMeftyPSyAxJD7MEGGkF2/nBjy7TuwxLCgZhi93SaDAZN4
    HHFP2HSWsypz38rE+GJyaRjbQ9zz6uCIQcOzg6BUqQDWy59rDNoc3tbcgp6VzE+7pg42
    fayw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796729122;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=J1pz+f1m1krm1MFkcIIovsZCwIlgqnxQ5fpr4Ncvot8=;
    b=gB8Y8iWg9EBuxHr7biiFk5rZUSCiASL86AJqheTFDyRnttjm5kZkFGu1Vsbf61yxkC
    XCFP/e1UU3XBCuuZIx5/KX5G3tLt6zTRj5gGa8cphLBm2hZhc2GrmHyR70u3f+m9oFUr
    8wYCiaDdDPsL7vGzkS55b9qBwOX1vHZofNQ1E+pMFcvG4izWqRp92YbEVkZpJi/4Nro/
    KQJcLVTN1NTsF3eg9Ba4M6Utkm1nKSqekypWCai4KnglPrRZhg+01jp1quedIvbLv22E
    86XFl6no2cknUPwdxPEUAKHfZqVfuyRKqJWtWAM3KyztBTbzAXaf0e6cfM0O3e83ABmT
    SeIg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796729122;
    s=strato-dkim-0002; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=J1pz+f1m1krm1MFkcIIovsZCwIlgqnxQ5fpr4Ncvot8=;
    b=cSkhnvTBfTpTXy29G6KsJsyerjQ09+TjcWx04SHm3rxFw+dXb/26Qxcxahqzin8oyY
    o2h7toFN0kqT3tPcc543JlPFN83ipM6V7x/O+iP0FGY2XCYNwjBM+Co+zoktY4JSoTVh
    WxEho7LQi69LS1uLC/AnJsQD7+IkTzBBU4RlsKff4jAPdun76kVEMDFddR0tdEtEd2aJ
    /hGt2xMV82NM8h4heZTiUQAT/S+eNNDhvrNNPHh3fAqGMKNcqTADkT3s/N/yAb026Whu
    hHoT7CRoZ3++drMqQI8+qAJXV2znMm2g5A1h8bAuUnKvyWKwTu7SRT5xPQripawz7aVo
    CXvw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796729122;
    s=strato-dkim-0003; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=J1pz+f1m1krm1MFkcIIovsZCwIlgqnxQ5fpr4Ncvot8=;
    b=2IFHafJeH9ymyBKYUpCNdNEr7ZZTPchluqqZt1SvdtuIqPIe7DHRzAgM7szFqSGf50
    OwKFoQYi6lmJO5ccymBw==
X-RZG-AUTH: ":LmkFe0i9dN8c2t4QQyGBB/NDXvjDB6pBSe9tgBDSDt0V0DBslXBtZUxPOub3IZyk"
Received: from [10.176.237.11]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id z831ad2B8BPLUa4
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 12:25:21 +0100 (CET)
Message-ID: <81ea3a94a4262a7a5a2072dec179e0550609c23e.camel@iokpp.de>
Subject: Re: [PATCH v4 1/2] scsi: ufs: core: Support "ref" clock name
From: Bean Huo <beanhuo@iokpp.de>
To: Ajay Neeli <ajay.neeli@amd.com>, mkp@kernel.org, 
 James.Bottomley@HansenPartnership.com, robh@kernel.org, krzk+dt@kernel.org,
  conor+dt@kernel.org
Cc: alim.akhtar@samsung.com, bvanassche@acm.org, beanhuo@micron.com, 
	stanleyjhu@google.com, peter.wang@mediatek.com, can.guo@oss.qualcomm.com, 
	sai.krishna.potthuri@amd.com, linux-scsi@vger.kernel.org, 
	devicetree@vger.kernel.org, git@amd.com, michal.simek@amd.com, 
	srinivas.goud@amd.com, radhey.shyam.pandey@amd.com
Date: Tue, 08 Dec 2026 12:25:19 +0100
In-Reply-To: <20261208092123.740245-2-ajay.neeli@amd.com>
References: <20261208092123.740245-1-ajay.neeli@amd.com>
	 <20261208092123.740245-2-ajay.neeli@amd.com>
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

On Tue, 2026-12-08 at 14:51 +0530, Ajay Neeli wrote:
> The UFS core identifies the device reference clock by the "ref_clk"
> clock name when determining its frequency and whether the clock must
> remain active.
>=20
> Devicetree bindings should not restate in clock-names that an entry is a
> clock, so new bindings are expected to name the reference clock "ref"
> rather than "ref_clk".
>=20
> Allow "ref" to identify the device reference clock in both the
> freq-table-hz and operating-points-v2 paths, and when determining the
> device reference clock frequency. Add a helper for this check and retain
> support for "ref_clk" for existing devicetree bindings.
>=20
> Signed-off-by: Ajay Neeli <ajay.neeli@amd.com>

Reviewed-by: Bean Huo <beanhuo@micron.com>
