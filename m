Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721624;
	b=jamhyA/zc/PC3RaYLng9uJ+StDL1GJnF9Yvpe+R5+sTQNP5CBQE04kDhpaZUaG0gl98J
	 HvYf3IVWXbQTNSBi5+JfEourHcSNiRg7jCUaXt3sihLxPmE+Yr8XVCUALowHv0WVpVflv
	 a9BPzG1m81+/HHQtPNMKBPnH/cm0R/fctRH4OlXraQb8n8mFhsL7GCUt97Ic0whZnHLUB
	 yIGYthdhDKUO6c7CdQIV3Z9U4wpn7BzeOMbqtbNNTRpbC7qNnLukPiGpaAFcq1V5XGiLS
	 1uZ2PJjymPc7pIpmdRGjxKUfisUk0VhoxVsSP4a7Sog4Jlv94lgBNF9wLTcprgoca3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721624;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P7riX5g/+46ra/oEO0JRAHGlJ5eHEOv1/IwbhKpUGgo=;
	b=4VULH/PKQiglTc+l1v91nc1sZLuQfrl3IKaA0Hzlx/8w6kbVZdqUjPIxuTQ5Q7CuDxAc
	 e13Si9TiE0UTdkOqoilh+4EXVsqkLQZtCkt1aFc1b5NPCVri2YZexKWzTQ95O/20lvXl2
	 5H/SxNII+Hcn/2QJXctgNGk56T7dWvss3L4zJ4xyv9zSoEt2eKARhPb1sY1yX/iO4UFs4
	 z8lo4hS4miAHjkrT943fD9jD5X9K46x1qRh0GSNDZlcf+3x4qqRucZak2cOahvv7qbcZN
	 lem8tnxiVHkRvGw/GXRYeSDx0Cs75064/YRrj9d7XnCTfLpEZ6EcsGgdC0Jqf0lVOXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsVqaXVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D77F606A32F
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 23:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsVqaXVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 327891F000D9;
	Sat, 19 Dec 2026 23:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721624;
	bh=P7riX5g/+46ra/oEO0JRAHGlJ5eHEOv1/IwbhKpUGgo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bsVqaXVE5yW65N3kRthlpUKFG5U21Tq0eQluqbzIlzFiCseXocxzQNQ3QgevWH1Pi
	 OGIdhfT5TFgn6JE6/TOzbe6PbLI3qCr6A5JV2cTmtLgFwUfSpCygM/+HnID7TgGO8u
	 V4kW7HSVk8rMeMhRZ5Jvas/GZvL6Yeui8CtMzyczH3am5MxKM6/n4XEB2WH9jeOgiI
	 R1PRPmGGe+Wnq3L/ENVwnUi0bzW6lgKvzH5F9Qu6SU+iY6Q7VYU76FAoj7Wbcj2imd
	 X09vMQFUlx4QUewIIU6pNvnB1tn/AcLIrL2cNhbtNY/UZN1Q0UKP7rKkk/Gn9H5klW
	 p1NMpwO6/bLYw==
Message-ID: <sashiko-outbox-279925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: mpt3sas: handle non-EAGAIN errors in
 mpt3sas_base_attach()
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261219225711.31509-1-davemadmaxxx@gmail.com>
References: <20261219225711.31509-1-davemadmaxxx@gmail.com>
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
Date: Sat, 19 Dec 2026 23:07:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: mpt3sas: missing Fixes trailer for mpt3sas_base_attach()
  bug fix
--

commit 74ed7047ad519d333161aa8dff4f968b85265119
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> scsi: mpt3sas: handle non-EAGAIN errors in mpt3sas_base_attach()
>
> In mpt3sas_base_attach(), the error check 'if (r) goto out_free_resources=
;'
> is nested inside 'if (r =3D=3D -EAGAIN)'. If the first call to
> _base_make_ioc_operational() fails with any error other than -EAGAIN
> (such as -EIO from _base_send_ioc_init() or -EFAULT from
> _base_event_notification()), the error is silently ignored and
> mpt3sas_base_attach() returns 0 with a non-operational controller.
>
> Move 'if (r) goto out_free_resources;' outside the -EAGAIN retry block so
> all failure return codes from _base_make_ioc_operational() are handled.
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
This looks like a bug fix for the nested error check introduced in
mpt3sas_base_attach().  Should this include:

  Fixes: 19a622c39a9d ("scsi: mpt3sas: Handle firmware faults during first =
half of IOC init")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219225711.3150=
9-1-davemadmaxxx@gmail.com?part=3D1
