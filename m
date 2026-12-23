Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013814;
	b=L01CqbyShbJ8LXs55crXyS2zaofioZaDxar7tMw4uTEUyXFv6w6cD6nitaqBAlWYuBby
	 EXb7g+mTAlj+U2TUwOMztzsqtxiPK5w7D/r/sPLwOpsYLOTAenAu3qfLhA9Gffu3NkuDh
	 a22xIilNk7nzzZBG1/RbW36Fo+6JwIAIWMUg4EWYm7gLyhKgir2Qvpn5vo6QnnmJS69Go
	 lr9JQ/VqT4BtMnnTHhf//mQlhNmtm8PYnNx63baMNG+npbG6pnMoPGAdk4SISZJtIJCut
	 ElZqcumE8biouLwQmoq7hSoerICY5NJSE1lmA2aVWqLUVwnR2MungymZsag0hIKdvZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZpJMSCdLCsDYFtH2cLSeMmuQ3rbkIi/wKPm7nMj2h4w=;
	b=xFCpqtdWrfSrDd2fnE9sWTjLhHlM93e8Z7SRbJ0fubReJN9RUl0dFsMnbk0N0kEGmRPL
	 osFclsUDakioO7zkavvFdhUKaZDgP5Ni7PCCPACwKcp2yVwtPm3y0ycfoHpLbDcLh/vmg
	 yGsdOGZOiQ29NcacVSUzxpg/ux6H5ovkuWuXVKufvpEsgAuWtoK1qWjEbHBlJEh+gJqAm
	 i6h59kp3/7RrbifG/vPD/XN8ba+x7WUrKyIMZpzu4fT9vKIymP4BXY4i88bpn6STWA91f
	 SvRQj3K+Dr8J2wFQnwfLepqW5ycAHfql9yNp9go8HM54ePOWhDyGfFynZ/4jwaPVTzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSXPK05c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07465606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 08:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSXPK05c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DFD51F000D9;
	Wed, 23 Dec 2026 08:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013813;
	bh=ZpJMSCdLCsDYFtH2cLSeMmuQ3rbkIi/wKPm7nMj2h4w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PSXPK05crHSMM/UtZ+7FyRQ/AEKK2+h3G72K9ZSYE9qC65hd9cR+U9Z/sbqz0fK3b
	 MYJ2p1vYjmlAn5luxASVGQWgQZ1fejOI4FCzIP65tTbvCb3XS3itzL7C8IoiYSbxx4
	 fOFVW2nRx3RAsg1yqPfcXxZ1300J98cCnLh/NNRwlLm/onbSGJdKdHSml3Y0CGznKU
	 xSF1PV1fZDBZM+dOPoIej3FnhWPnMVhrTV+fFEU8s9lpKqelxyUsqI/KIDqGtgpazb
	 vL5h6hTtdc54HHcul6D0iYAtDx2RHVZu7AK3slVBCmIJ86JUfD5x7OfshN8LlFITaj
	 eqio4/JboxZYA==
Message-ID: <sashiko-outbox-285783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: esas2r: Free the firmware buffer in
 esas2r_kill_adapter()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <179801307160.3150435.1906067656989953342@gmail.com>
References: <179801307160.3150435.1906067656989953342@gmail.com>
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
Date: Wed, 23 Dec 2026 08:16:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] scsi: esas2r: unlocked firmware buffer free races with ioctls
  on teardown
- [Low] scsi: esas2r: duplicate free_fw_buffers() logic in
  esas2r_kill_adapter()
--

commit f4b636b4d569227cfbd18a08160bb843b9f6ddef
Author: Alex Guo <alexguo1023@gmail.com>

scsi: esas2r: Free the firmware buffer in esas2r_kill_adapter()

This commit frees the coherent DMA buffer in a->firmware.data during
adapter teardown in esas2r_kill_adapter() to prevent leaking it after a
partial firmware transfer.

> diff --git a/drivers/scsi/esas2r/esas2r_init.c b/drivers/scsi/esas2r/esas=
2r_init.c
> index 0a35f19537680..7f9299d246ae6 100644
> --- a/drivers/scsi/esas2r/esas2r_init.c
> +++ b/drivers/scsi/esas2r/esas2r_init.c
> @@ -571,6 +571,13 @@ void esas2r_kill_adapter(int i)
>  					  (dma_addr_t)a->ppfs_api_buffer);
>  			a->fs_api_buffer =3D NULL;
>  		}
> +		if (a->firmware.data) {
> +			dma_free_coherent(&a->pcid->dev,
> +					  (size_t)a->firmware.orig_len,
> +					  a->firmware.data,
> +					  (dma_addr_t)a->firmware.phys);
> +			a->firmware.data =3D NULL;
> +		}

[Severity: High]
Can freeing a->firmware.data here race with concurrent firmware ioctls?

esas2r_kill_adapter() runs this dma_free_coherent() without any lock and
before clearing esas2r_adapters[i] or calling scsi_remove_host(a->host).

Meanwhile, /proc/scsi/esas2r/ATTONode (mode 0444) and the char device stay
open across PCI unbind until esas2r_exit(), so an EXPRESS_IOCTL_RW_FIRMWARE
ioctl can reach esas2r_write_fw() or esas2r_read_fw() during teardown:

CPU0                              CPU1
esas2r_kill_adapter()             esas2r_ioctl_buf()
                                    esas2r_write_fw()
  if (a->firmware.data)
    dma_free_coherent(...)
    a->firmware.data =3D NULL
                                      memcpy(a->firmware.data, ...)
                                        <-- use-after-free / NULL deref
  ...
  esas2r_adapters[i] =3D NULL
  scsi_remove_host(a->host)

Depending on timing, this causes a use-after-free or NULL pointer
dereference in esas2r_write_fw() / esas2r_read_fw(), a double free if
free_fw_buffers() runs concurrently, or a leak if allocate_fw_buffers()
runs after a->firmware.data is cleared.

Teardown needs to synchronize against firmware ioctl access or free
a->firmware.data only after ioctl entry points can no longer reach the
adapter.

[Severity: Low]
Can this reuse free_fw_buffers() from drivers/scsi/esas2r/esas2r_ioctl.c
instead of duplicating it?  esas2r.h already declares esas2r_read_fw() and
esas2r_write_fw(), so exporting free_fw_buffers() as a shared helper keeps
the firmware buffer cleanup in one place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179801307160.315043=
5.1906067656989953342@gmail.com?part=3D1
