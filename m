Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203801;
	b=0f1GrYahWSxbBcFMS/xt9/pk6qFu7d8JBBa1Jt67gUBZ0xvTimuxKe0uxprVNfA3mtDV
	 ErVeGjm5c+VGagFEB7mb4kUWcpzpfVs7I5PXu8/MExdt6fjhT5oHpl4P1I9NwqtWaOqf6
	 s7Dq6/iyI4t2Fn51zVeKnAqHTHEGLO0Du1oI+NnU1M67gqlm8x/nlTLtVWcRWm1XIsIgy
	 SNYVhznxjImMihZPKOz+r9Tzrqdj33pS3m1WqLuS7fFhjucjAs12wYsrZFYxyvvaFWPxP
	 9YWQ7Syr6/Hg5aAkohkY5CR9X9xtiNVrPH35O7ZZdeie53tku8cTtIYUIPU+rwaDZzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203801;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6QgFSn7Ox5ZnnFxB4BTEU0rbYsY9Nusev4ZPgmUK4b8=;
	b=1ob6hnG0Tu2SAmqj9xkiZXxvQKKrM6mwd+haztCRU8Cd4FtO0ETFygPXcKWkmU5ICukD
	 TUgWp9rhGVGCs+MCKfSHyfjap5yhc8Q13MSe0qCcVcImp0vQnWz23G49lRlHn52KEl2YX
	 rFkk+yfP7zWxFziEASdo3PNvVM26G0b825eFfsDtC7ZMI5JnN22hLxuJ/avNUkFJzJrWq
	 7WhCx2rmKj+JZQtGQq+IsQWWhfng0ZWHwnRSz+8xUaZ1EOPmSCAOyPSq/Iwrny66MGL/0
	 4bUeycjihPus0StpAUCK73c96B2gz+6USrftf0Wggi/65iK3FMtNyyQtBQvQweuRtjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjoR0sL7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC23606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjoR0sL7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CCD61F00936;
	Sun, 13 Dec 2026 23:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203801;
	bh=6QgFSn7Ox5ZnnFxB4BTEU0rbYsY9Nusev4ZPgmUK4b8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TjoR0sL7rDUQLvZwU8Cb18rOxIy4TgWELIyxoogNTN0ATtCW/CVmzA7RD1epoIqpr
	 b3UjkakUqEffh4zUcXFxDIRPY/XGYkpQR+BekxI21OapDPWYt1gdb4j/MIXf4Swecf
	 pDS7qDsR5JzUGhr7zQeKr2q0iNBSOFu0/R9zcPJW7AQgkBKl1LlfTMTB5uUPKQjjPQ
	 JuXR4OO1BWmgtxoaZQqRAj16LAl7r16mn8ZUK4ML/KTlwn6rPerZ+j9T27VwWHQWZx
	 jztYDKHRzQO9p5ZFwghVeUSPpeo/qeMLMzM7h1TZOVjw5AqV7+CyTAHjqguBSuIT9p
	 thcMikM80kViQ==
Message-ID: <sashiko-outbox-267424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/16] lpfc: Rework calls to
 lpfc_check_unload_and_clr_rscn() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nigel Kirkland" <nkirkland2304@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261213233022.89178-8-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
 <20261213233022.89178-8-nkirkland2304@gmail.com>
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
Date: Sun, 13 Dec 2026 23:16:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: lpfc: missing Fixes trailer for bf81e9cd1767
--

commit 40d382641ce88b6d67d9c985535a85261aa02e4b
Author: Nigel Kirkland <nkirkland2304@gmail.com>

> lpfc: Rework calls to lpfc_check_unload_and_clr_rscn() helper
>
>         The lpfc_check_unload_and_clr_rscn() helper tests
>         and condtionally clears lpfc_vport flags.
>         To test both the FC_UNLOADING load_flag and the
>         FC_RSCN_DEFERRED fc_flag, calls are changed to pass a
>         lpfc_vport structure address to the helper.
>
> Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>

[Severity: Low]
This fixes a bug where lpfc_check_unload_and_clr_rscn() tested FC_UNLOADING
against vport->fc_flag instead of vport->load_flag.  Should this include:

  Fixes: bf81e9cd1767 ("scsi: lpfc: Clear deferred RSCN processing flag whe=
n driver is unloading")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233022.8917=
8-1-nkirkland2304@gmail.com?part=3D7
