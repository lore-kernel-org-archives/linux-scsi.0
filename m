Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232305;
	b=ooyERvyUj5ASx0XfnxbvtksLgRnoYn76HwqjjghW1VhqSdAJduM0HKtJqknkCvylri9r
	 a/WT1o/DMiyuwLV+JJcqYdvXE84zxw9azfMSr5Ep6FZsukAJj51jkwlkD4hhl3wxeU1PU
	 /hNW/jRVvEB4bTjRjcX0TNirasu1bCSbex98kLIaIgdh+fa1snPAqW246SuCcKygoUvqk
	 4s6M07JpZJHp2rHWbT/uvkSBQ/mI1yDprBhKJ95OfeCugGcPDBwa7l/uCacklrrwbsAGE
	 xkBxZajtf9GCr7HAoYXJKOcsy4MnbrSQQZ4YUDOXTJvXUskSusUVWqfCcnyZTwV2GoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DEBFyV6c5TiebtXzapkLsDjhSV3fQ6L5EuEv+BOGEO4=;
	b=5n9knuUFY8ujmGFJupSJaR1m1kfZ3yG7WfZAp+V9yVei+E6nxZnTMzDLHyOVR+P5aI92
	 lgDA9IRL0AuyLJ9eeNNjktw/Ab8tXaOstM0/V443nvS7Yp8QnHjpQVebsUjbtbRj6P9E4
	 2l2t1iv2weMiR1KOvWT1SoisZxTYGphEamyT/7VDyLJ6fY2ucXr20niW2Lgh4Td/M7T65
	 rB4IWSfT7X9/uewBOWcPcTYHQ+5mXUvdDPfQSSzKzLDBJWiXGN2Dt4IDfamIuU15evs5e
	 ge4CbDul74fX8LBbtlPZLKlL5bThVlDfka76Gj4MKICSHLUymkb2WF+2YFmq4jOt9Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgG7xy5u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9B7606A32D
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 07:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgG7xy5u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46EB01F00936;
	Mon, 14 Dec 2026 07:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797232305;
	bh=DEBFyV6c5TiebtXzapkLsDjhSV3fQ6L5EuEv+BOGEO4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HgG7xy5uCafMUS8O3t94tTADvlCI2ExY6zWxaTuHnFuzOzR4L+IR4MoDf/7Feu3Ub
	 U16IPsCXk4maBQmXUZ4EMF0o6vI+i6mGfa6E+EWSE05s5FjxVQoiBkBptopwEqYBVh
	 YipW9m9/YsuMeu1PKDR+ohe7ihXOz2BLa/kGd4I18wYamnOmHgBaMobRPD2kVA9gB8
	 CeH8TBEapUuVRPle6eUkwQmacIyeOG582XmxESU+kJC1ivrO5VWqPLP0P0nYSZ/HOz
	 /y9+5tsUBLtEBHyErHcBjAzsJQUGgly7y6/IYDIYaXhhnjqQr/9Qbuqu89oxrmh9o8
	 WksXmzthFmCRQ==
Message-ID: <sashiko-outbox-267959@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: mvsas: Only unmap memory resources for the extra
 BAR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shuo Qin" <23159100078@stu.xidian.edu.cn>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261214070122.51492-2-23159100078@stu.xidian.edu.cn>
References: <20261214070122.51492-2-23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 07:11:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: mvsas: missing Fixes trailers for regs_ex iounmap bugs
--

commit 6e1e3f115870e9f5d9e3137a66bd37a55506530b
Author: Shuo Qin <23159100078@stu.xidian.edu.cn>

> scsi: mvsas: Only unmap memory resources for the extra BAR
>
> mvs_ioremap() maps a memory resource for regs_ex, but stores the raw port
> address when the extra BAR is an I/O resource. The 64xx removal path
> unconditionally passes that address to iounmap(), which warns about the
> invalid mapping. The main-BAR validation failure path has the same issue.
>
> Only unmap regs_ex when the extra BAR is a memory resource. Keep the
> existing port access convention and the 94xx offset aliases unchanged.
>
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>

[Severity: Low]
This looks like a bug fix for passing a raw I/O port address in regs_ex
to iounmap() in mvs_64xx_iounmap() and on the main-BAR failure path in
mvs_ioremap().  Should this include:

  Fixes: 20b09c2992fe ("[SCSI] mvsas: add support for 94xx; layout change; =
bug fixes")
  Fixes: 0a66ac17abf2 ("mvsas: always iounmap resources")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214070122.5149=
2-2-23159100078@stu.xidian.edu.cn?part=3D1
