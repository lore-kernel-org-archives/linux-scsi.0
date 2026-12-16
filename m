Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402410;
	b=k9P7rAXhLFQS1g36QX5bInaTGfMAuvZn9PWvfqAPA//F5XHN3aKlr/0HNJSNbRDV6Byq
	 IAhtHwzhjFNqW+9wQRBY7swJUa+FR5yWTOxnNOpRqEpIjKirtziBlkRXGDWY0ZAhOkkLP
	 sii/BtX81DZkrOF5nezkS9zAt/Yf4yaXPuAFfhF2dDDrysf+f/2r3C1v2jSucGJXOIrbf
	 bzSyGQxGohP82VwCScSbFHhJ/1lw6K6+CMzNWWXNlEDBA7I9ox7t5COxWAfuNrbF2Deeh
	 gJkO3yXK12VE41Yfp0ELe2wQiyKNDCw8db5tcWa/QAaYOpGN2YIsM4xrKu4O8gT7TNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402410;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=whIGng6YeZ7l7OImoIyhhtFOhEg2FY04TjUzDVHhYLw=;
	b=vMsEN99nl3vDwZRuXC3PhajempPpPmnAnnvozCnio7TzTdb+WnLLsoi1H4H+J9rDwm0V
	 x/gczYHHtwa/c9LxtXqH+uRCi8r/pbzVs3m8OxcJYOhxdXfM0dvfFENHxs0YM5GJKw13V
	 A4geGd0ucfdZdEJ7tydNYtVrbg/wde7gamlXf1xaaes4lTGdVb/5Ilgj4rDg+NX4i8uje
	 vDBPSN2LDhXNx2vSANHYAwRSXj/EhUGuI3MdtR8OIbYv8b023jzROWjhIXlExrfqVwzpR
	 gIRjORDc5OH2sL4/3ALMH6W5bUxVGrOkgfXMDGE4pd2IKtAd72bUYtPHg7jEq5D/ZeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPhHT5f+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3711606A31D;
	Wed, 16 Dec 2026 06:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPhHT5f+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D2741F00936;
	Wed, 16 Dec 2026 06:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402409;
	bh=whIGng6YeZ7l7OImoIyhhtFOhEg2FY04TjUzDVHhYLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nPhHT5f+m52zvw9b0xXBw5t94hQ5xwSzlvv1P8Den7Sao5URo/U6bJ3aYQtxqGzCz
	 itUlN9jwBkoQ5l/ct5HvngTML8iWvttkcPwMlkyT95au+XL+/nJ7MojI/TdgbKilPq
	 DkXDbCMYyb9dHp/4VuJtanG0jVN8liWY/QjhI/T3edy1T/q0oyHniKN/aoj2WacGSl
	 M/iu4uCj5R8g/EdanidvdUwMfiG0ob68xZQIaEqYMCxKQ42KzV30JhvAG0rAbUA1jr
	 HmG3kjoDuzt8UeYlOko3RTT4T3hdM1kYX9YOXR6G/BBEA3A+QUlf9uRNN6pXqCrf4m
	 AoGB3qGagyTzg==
Message-ID: <sashiko-outbox-272306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] vhost-scsi: reject misaligned T10 PI segments
Reply-To: sashiko-reviews@lists.linux.dev
To: Paulneja <paulnejaoff@gmail.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261216061103.2950294-2-paulnejaoff@gmail.com>
References: <20261216061103.2950294-1-paulnejaoff@gmail.com>
 <20261216061103.2950294-2-paulnejaoff@gmail.com>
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
Date: Wed, 16 Dec 2026 06:26:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] vhost-scsi: rejecting unaligned PI segments breaks
  VIRTIO_F_ANY_LAYOUT
- [Medium] vhost-scsi: -EINVAL from vhost_scsi_map_to_sgl() leaks
  virtqueue descriptor
--

commit 4449c196210c53009e88f9373568406183df5fbe
Author: Paulneja <paulnejaoff@gmail.com>

vhost-scsi: reject misaligned T10 PI segments

This commit adds an alignment check in vhost_scsi_map_to_sgl() to reject
protection information segments whose offset or length is not a multiple
of sizeof(struct t10_pi_tuple).

> diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
> index 8beeff06a7a72..9c756a6ea4c40 100644
> --- a/drivers/vhost/scsi.c
> +++ b/drivers/vhost/scsi.c

[ ... ]

> @@ -876,6 +877,13 @@ vhost_scsi_map_to_sgl(struct vhost_scsi_cmd *cmd,
> =20
>  	while (bytes) {
>  		n =3D min_t(unsigned int, PAGE_SIZE - offset, bytes);
> +		/*
> +		 * sbc_dif_generate()/sbc_dif_verify() expect every PI entry to
> +		 * hold whole 8-byte tuples, so reject segments that split one.
> +		 */
> +		if (is_prot &&
> +		    ((offset | n) & (sizeof(struct t10_pi_tuple) - 1)))
> +			goto revert_iter_extract_pages;

[Severity: Medium]
Does rejecting non-8-byte-aligned PI segments break VIRTIO_F_ANY_LAYOUT
guests?

VHOST_SCSI_FEATURES advertises VIRTIO_F_ANY_LAYOUT and VIRTIO_F_VERSION_1,
allowing a guest to pack the header and PI buffer in one descriptor.
struct virtio_scsi_cmd_req_pi is 59 bytes and struct virtio_scsi_cmd_resp
is 108 bytes, so packing either leaves prot_iter at a misaligned offset.

The VirtIO SCSI spec also does not require 8-byte alignment for PI buffers
(alignof(struct t10_pi_tuple) is 4).  Unlike the data path in
vhost_scsi_mapal(), which falls back to vhost_scsi_copy_iov_to_sgl() on
-EINVAL, the protection path has no bounce-copy fallback and fails I/O.

[Severity: Medium]
Will returning -EINVAL here leak the virtqueue descriptor in
vhost_scsi_handle_vq()?

In vhost_scsi_mapal(), -EINVAL from the protection SGL mapping is returned
directly to vhost_scsi_handle_vq(), overwriting its default ret =3D -EIO and
jumping to err:.  At err:, -EINVAL is reserved for an invalid response
buffer from vhost_scsi_chk_size(), so none of the response branches match:

drivers/vhost/scsi.c:vhost_scsi_handle_vq() {
    ...
		if (ret =3D=3D -ENXIO)
			break;
		else if (ret =3D=3D -EIO) {
			vhost_scsi_send_bad_target(vs, vq, &vc, TYPE_IO_CMD);
			vhost_scsi_log_write(vq, vq_log, log_num);
		} else if (ret =3D=3D -ENOMEM) {
			vhost_scsi_send_status(vs, vq, &vc,
					       SAM_STAT_TASK_SET_FULL);
			vhost_scsi_log_write(vq, vq_log, log_num);
		}
    ...
}

Because vhost_add_used_and_signal() is never called, the descriptor stays
uncompleted until device reset and the guest command hangs until timeout.
Returning -EIO (or converting -EINVAL to -EIO in vhost_scsi_mapal() when
not bounce-copying) would send a bad-target response and complete the
descriptor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216061103.2950=
294-1-paulnejaoff@gmail.com?part=3D1
