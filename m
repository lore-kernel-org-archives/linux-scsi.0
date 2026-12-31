Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708881;
	b=rGUWEiQtQW+ELD/PQ5pY6pL348Q+dknmwuDhgi4kT+nBIlU3YdM+Wx8POxT3tu+OM7DB
	 Q2whEfxBOXmXyWgbX/nf1AmhjV9nD+EBM/yiHFx6+W34tQKkQQW037QFxlsF3F4+5qvsx
	 ZHgnioO5l//z7g31X3QBMP6NHao2EtKiNsE2mdXkxu4F7Obz8dSmrtCvsE8lJFDJSWywU
	 OVMTMtrjfgXO+SHun0Syl6gcawBudBsa7s7ZIoCL89smH3BaoKKdWXRKLK8UuKmrbiCOT
	 vTd1Wam8H+lFkJitTu0X9QbGv/HR5N0rL3joPIenuZMFB1A/L/3nXbdfWHcnQ5X9s6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708881;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8EkrF0i9nOaN5OpX72ryFoy47DVjH1SAyM0teKHaxX0=;
	b=MYjsHSJp3Ph4zLoo/+VcYwphqgubKF68/iGZMIsTQzef56fwl0ICn5DceK7xYQm3ilZt
	 zWnFceaCS+TDBPnxaXq17ufcH08UiBpVKoHBvW9oyt+h1UquBa4B67WwbwoV8IMQbRE8L
	 h7KyMHQjugUBenzwBwVSvErRE70P9/u0jYdntghVjDKoMpYDGClvEKnT8AqHfoPMq0UrI
	 qkC8A5O+hkfsdbvLgDjS3wphqP24SqShSPS5ECdqg8QZiI+giwPXy4111nttMAb2gfkkI
	 5TZzvSgaA7LKvoHMH1Tt+kw0/nk72ez7t5GJGU3U+ecEgGqnFs9WrNint/osBImgv7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8xcxSxM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B937E606A31F
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 09:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8xcxSxM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68D311F000DA;
	Thu, 31 Dec 2026 09:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798708881;
	bh=8EkrF0i9nOaN5OpX72ryFoy47DVjH1SAyM0teKHaxX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b8xcxSxMALqPe+XgVGZt9qQGKF8QicLYIt7XpFt2jmx8L4QbzrYgt3NkbP+D2tM1p
	 M2mRvk/lc1xRfJJFFYpTjfWTteQkKFXmB2Q8XQB5ifS1yMF6NqaZBw+/3aU1qxj1BC
	 7bksXDfuPQ1Rg6NRtjf+QlOgzM71CWgWw7/3SmU8jfIyLlbGjBPX0Zd4sCgKiNfYNn
	 DBeIMFAT3A/0BApoKW32PTfNNmMkq8pXztxyGzZxjTqp/6MX6AA13WWB7z32GEJQ5V
	 L2z4qRnK0HFZ0ilho1XBo1Eq1sJUVnxXHWf5KYru4Dl8cG5YnM2Djijsq/lW465FyS
	 4px1ubMUBi4dw==
Message-ID: <sashiko-outbox-293773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] scsi: st: validate EOM sense residual against
 transfer blocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Li" <junlin_0118@163.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261231091004.2926086-1-junlin_0118@163.com>
References: <20261231091004.2926086-1-junlin_0118@163.com>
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
Date: Thu, 31 Dec 2026 09:21:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: st: double count subtraction masks -EIO on ST_EOM_ERROR
  in st_write()
--

commit 23a5afa98013195350596709508fd2a8309b74e8
Author: Junlin Li <junlin_0118@163.com>

scsi: st: validate EOM sense residual against transfer blocks

This commit checks cmdstatp->uremainder64 against blks in st_write() when
SENSE_EOM is reported with a valid remainder, routing out-of-range residuals
to the ST_EOM_ERROR / -EIO path via undone =3D -1.

> diff --git a/drivers/scsi/st.c b/drivers/scsi/st.c
> index e9d41e3cc2dd3..1d594cd7e39ce 100644
> --- a/drivers/scsi/st.c
> +++ b/drivers/scsi/st.c
> @@ -1827,16 +1827,19 @@ st_write(struct file *filp, const char __user *bu=
f, size_t count, loff_t * ppos)
>  			DEBC_printk(STp, "Error on write:\n");
>  			if (cmdstatp->have_sense && (cmdstatp->flags & SENSE_EOM)) {
>  				scode =3D cmdstatp->sense_hdr.sense_key;
> -				if (cmdstatp->remainder_valid)
> +				if (cmdstatp->remainder_valid &&
> +				    cmdstatp->uremainder64 > blks)
> +					undone =3D -1;
> +				else if (cmdstatp->remainder_valid)
>  					undone =3D (int)cmdstatp->uremainder64;
>  				else if (STp->block_size =3D=3D 0 &&
>  					 scode =3D=3D VOLUME_OVERFLOW)
>  					undone =3D transfer;
>  				else
>  					undone =3D 0;
> -				if (STp->block_size !=3D 0)
> +				if (undone >=3D 0 && STp->block_size !=3D 0)
>  					undone *=3D STp->block_size;
> -				if (undone <=3D do_count) {
> +				if (undone >=3D 0 && undone <=3D do_count) {
>  					/* Only data from this write is not written */
>  					count +=3D undone;
>  					b_point -=3D undone;
> @@ -1857,7 +1860,7 @@ st_write(struct file *filp, const char __user *buf,=
 size_t count, loff_t * ppos)
>  				} else {
>  					/* EOT within data buffered earlier (possible only
>  					   in fixed block mode without direct i/o) */
> -					if (!retry_eot && !cmdstatp->deferred &&
> +					if (undone >=3D 0 && !retry_eot && !cmdstatp->deferred &&
>  					    (scode =3D=3D NO_SENSE || scode =3D=3D RECOVERED_ERROR)) {
>  						move_buffer_data(STp->buffer, transfer - undone);
>  						retry_eot =3D 1;

[Severity: Medium]
Can routing out-of-range EOM residuals into the ST_EOM_ERROR else branch
overwrite retval =3D -EIO with a positive byte count on multi-chunk writes?

The write loop already executes count -=3D do_count before calling
st_do_scsi(), and the ST_EOM_ERROR else branch subtracts do_count a
second time before setting retval =3D -EIO:

drivers/scsi/st.c:st_write() {
    ...
		count -=3D do_count;
    ...
					else {
						count -=3D do_count;
						...
						retval =3D (-EIO);
					}
    ...
		if (retval || retry_eot) {
			if (count < total)
				retval =3D total - count;
			goto out;
		}
}

On a multi-chunk fixed-block write where remaining count >=3D do_count (such
as a 64 KiB write with a 32 KiB buffer failing on the first chunk), the
second subtraction drops count to 0.  The exit check then sees count < total
and replaces -EIO with total - count (65536), reporting full write success.

On single-chunk writes where count < do_count, the second subtraction
underflows size_t count and only preserves -EIO by wraparound.  Restoring
count (such as count +=3D do_count, matching the non-EOM error path) instead
of subtracting do_count again would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231091004.2926=
086-1-junlin_0118@163.com?part=3D1
