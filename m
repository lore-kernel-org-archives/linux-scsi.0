Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916678;
	b=NyQAdEkdHNUDaSz2W9uBko+SSJdC4eCd05Ab/6btMyKdqRrYON2JUW0PusgfhFazozDB
	 pxBA7Ke40R3XgSmh0ul9iVNc1El45uRiqdIYftXx5cJw+LjyN+h6cMjE7+f2fAFSeiD5K
	 /jKwA/ZUNFnVJ02WTErzKuUmyoggLHWcE6WO/34f5eRI0yw6R6Bg3xAkCm8nWop+Cq6+T
	 nKvFQ3/lxVL0ha+q+XY8u+pah0GMinzhz95T19nMG42O7aKKjj1GL98BGOChJxof3Uwb6
	 1/aeqnwPKswvmXe3DLSRhdg31/bU8qLxSsxaKczE+qEE+1SmNv7y5qVdlY9NHOzvskQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916678;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kFu4xSSgdN3xWUBhfijBq8g9syszdHiqxel3klsEr0s=;
	b=Dvp1vNO1b/i8ulVHWLNtPjPlS1myskiNUOwGI2I1lLVdDHvHnXwR4m8i1WIWeBHclUuW
	 w1NOAs8M6LD/UKexKp5Kq45L7yWg9T2M5r/W8nrDzrb0ddsJn+ddcShBBy+4NL45+NbP/
	 e1RQZFeQThXKvXAvXZArOxAgIiOSYagfESUNCIqsEoA0NQOUpJCWz+3bUeBvpEsZwmCk5
	 fU98J0XKFUEnqXcB+ZntYmiJW52sJWZb7HtDw+beL3BuDq741HBOkIUmbn7VLScd+M+P3
	 /UT9e3ySm0+RTvzli1kEDbFHX+sjqtxDpEdsntfMKWLv5pVylgZqO2kCRXPi8qO4LsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnxZARDn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461FD606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnxZARDn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E69AE1F00A07;
	Thu, 10 Dec 2026 15:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916678;
	bh=kFu4xSSgdN3xWUBhfijBq8g9syszdHiqxel3klsEr0s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hnxZARDnAG6grPRBMfTqa5Dgh6K7QZfAUn70QWtopGtu5y5loZTrF+eeJGADASMO+
	 aZ2AhGBHeXpMQik25qNM07Dn+oJnB/S7Tlp2eOiTBbaRCHyhpexDUu6WZlcAvgSfkO
	 wxMQnEZR4H27FoJOLwKI3KLfYtOcmhZArVtP3lC7x1o6MQ0x5USVNsOdlJwSy2QSEL
	 rTjxNQtTDYokYRWgBiE8FX1YSlSu7+9rBnlmRweHejwp5a++qrROFZxEu7lHKqL69U
	 IxSt7k/LGmpz1DGKBRTbGXkm/7s6AjSYWj10pxdQNhaAi0bpe0soyubaYmZq6AGLmD
	 pqmoYhhMpNkIA==
Message-ID: <sashiko-outbox-261452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: qedf: Fix potential queue array leak on
 allocation failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261210151723.429074-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210151723.429074-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Thu, 10 Dec 2026 15:31:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: qedf: duplicate global_queues free outside
  qedf_free_global_queues()
--

commit 7db0b6afdf8e555ed8470c875e2f26a3daf37f56
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

scsi: qedf: Fix potential queue array leak on allocation failure

This commit frees and clears qedf->global_queues in the allocation failure
path of qedf_alloc_global_queues() after calling qedf_free_global_queues().

> diff --git a/drivers/scsi/qedf/qedf_main.c b/drivers/scsi/qedf/qedf_main.c
> index da429b3a42838..e8319922b1227 100644
> --- a/drivers/scsi/qedf/qedf_main.c
> +++ b/drivers/scsi/qedf/qedf_main.c
> @@ -3165,6 +3165,8 @@ static int qedf_alloc_global_queues(struct qedf_ctx=
 *qedf)
> =20
>  mem_alloc_failure:
>  	qedf_free_global_queues(qedf);
> +	kfree(qedf->global_queues);
> +	qedf->global_queues =3D NULL;
>  	return status;
>  }

[Severity: Low]
Should kfree(qedf->global_queues) and clearing qedf->global_queues to NULL
move into qedf_free_global_queues() instead?

qedf_free_global_queues() has only two callers, qedf_alloc_global_queues()
and qedf_free_fcoe_pf_param(), and both now call kfree(qedf->global_queues)
right after it.  qedf_free_fcoe_pf_param() also leaves qedf->global_queues
non-NULL, and qedf_free_global_queues() indexes gl[i] without checking gl.

Moving kfree(qedf->global_queues) and qedf->global_queues =3D NULL into
qedf_free_global_queues() (guarding the loop with if (gl)) and dropping the
duplicate kfree() in qedf_free_fcoe_pf_param() keeps alloc/free symmetric
and clears the pointer on normal teardown as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151723.4290=
74-1-liguangshuo@mail.sdu.edu.cn?part=3D1
