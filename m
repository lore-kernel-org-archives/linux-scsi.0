Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333669;
	b=zr13wwPvFjyNT6yjI6uftcbrPac39Sd/i9K4FgA8PhZ+XYxQfseEMpv3YMHsefypIGtb
	 kgX+ZuXz8gfhBFqL+dpLyvUrF9F0SXGhQRMBBRVB8PQYY5rbr2adiFuHJkbuUqohOcqFq
	 AZzXu6Tp/ZfD2Wi+QZ5uICoIYHmTtHdmijcZUeKwb1DKZjbGOGtvxsy1svEu9f9U2dqrc
	 SAfWlDEhgyuYz9dahwgO+p8NaXYPGaIfn9SjlrT2p1XBJ0k0UcAr5xvXZI1ONlqiZPX9h
	 ugNA83CWBvSiVuCWCUVQZaaZTSwBxRMwp1XsCugZCUa4k5RVWJH+wjq8irKbPhOAR9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333669;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ed81DiHD+A0vtDdR6qLlBD41kjXWKhJfFr5U0H6ytGk=;
	b=qwIfcRFckS2aQcxlbqIVbT151PBEYeZGuBei+UI4jDWxGkz7OeEi96xXQD3YHvpRejya
	 12tXT6krXZK9lHhm7aQBA/gNKBPzl0LWA2x/pg3ovGP5+6jaPsNsjyL/Z9am8PmlO464W
	 B/NSY3GhULXOpSYAjrzfK8o+AxCExvWiG426qrQ4QXe5okvY9rMcz5jiTQcL/o+uJeWp2
	 4tmfKNQSZLDiHj7Vi9LGOqeNVCcs8GbbHXVzTsrSdq/YUcGBP+v98QrvdJeOgBHEZD82j
	 EPI9alJ96Ue89u3sZ8WpBrV0eIymu5CcTLUmFyGQ04lP4LEm6lsL4wpBHW4Q7vMlADQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5IHl6BV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA5C606A327
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 11:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5IHl6BV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA9BB1F00936;
	Tue, 15 Dec 2026 11:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333669;
	bh=ed81DiHD+A0vtDdR6qLlBD41kjXWKhJfFr5U0H6ytGk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=F5IHl6BV4MOs+4YoklVsANz05yf2PO9iVB+c1UojZhYJiNopgBMtXyFny1E2CLa54
	 QKyYtCqwIe0zQLBmDBYyR8nW7va7v6u07lMMY60ssUe+l1Sp3o7EUuS0VoOfm/sSbP
	 caM4gaIif9f2m0P1hR8aYv645LswfJRasi5oyakvxCmyu9XStwjF8j4DS+5v5uCcRZ
	 APjGLGJFhYaiIGA1xOTm8yHob69oZfuxPZQKUPvLHH+ujuF7yyfNMcu1+MssydvZtY
	 x+ZVfzfyxxmdEIiNDo7bCTLTdKLaJJSc0dkJgIfzbZS3sLxsJGihZVHmpHkONcKMhA
	 FdxCvumiHkniA==
Message-ID: <sashiko-outbox-270480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] scsi: libiscsi: Workaround invalid sense buffer
 length from NetApp
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jean Delvare" <jdelvare@suse.de>, linux-scsi@vger.kernel.org
In-Reply-To: <20261215120717.03d31ace@endymion>
References: <20261215120717.03d31ace@endymion>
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
Date: Tue, 15 Dec 2026 11:21:08 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] scsi: libiscsi: datalen =3D=3D senselen check misses padded iSER
  responses
- [Low] scsi: libiscsi: missing Fixes trailer for regression commit
  98b87885de4b
- [Low] scsi: libiscsi: manual pr_warn_ratelimited() prefix in
  iscsi_scsi_cmd_rsp()
--

commit 378d842a1599de9ec5ab7992c00c8639d924cbd7
Author: Jean Delvare <jdelvare@suse.de>

> scsi: libiscsi: Workaround invalid sense buffer length from NetApp
>
> With the fix for CVE-2026-74557 applied (commit 98b87885de4b, "scsi:
> libiscsi: Fix stale-data leak into the SCSI sense buffer"), we got
> reports of failures to connect to some NetApp targets. These targets
> return a sense buffer where datalen =3D=3D senselen =3D=3D 43.
>
> While the proper fix would be on the NetApp side, this is still
> perceived as a functional regression caused by a kernel update. Also,
> deploying the fix on the NetApp side could take some time or even not
> be possible on older models.
>
> So we suggest detecting this case, clamping the length to the right
> value and reporting the problem rather than plain rejecting the
> connection.
>
> Signed-off-by: Jean Delvare <jdelvare@suse.de>

[Severity: Low]
This works around a regression from commit 98b87885de4b ("scsi: libiscsi:
Fix stale-data leak into the SCSI sense buffer").  Should it include a
Fixes tag so stable backports pick it up alongside that commit?

  Fixes: 98b87885de4b ("scsi: libiscsi: Fix stale-data leak into the SCSI s=
ense buffer")

> diff --git a/drivers/scsi/libiscsi.c b/drivers/scsi/libiscsi.c
> index 2d04448432a77..2b823af93ebba 100644
> --- a/drivers/scsi/libiscsi.c
> +++ b/drivers/scsi/libiscsi.c
> @@ -935,6 +935,13 @@ static void iscsi_scsi_cmd_rsp(struct iscsi_session =
*session,
>  		}
> =20
>  		senselen =3D get_unaligned_be16(data);
> +		/* Workaround NetApp bug */
> +		if (datalen =3D=3D senselen) {

[Severity: Medium]
Does this exact equality check miss 4-byte-padded iSER responses?

In iser_task_rsp() -> iscsi_iser_recv(), iSER passes the 4-byte-aligned IB
payload length rx_data_len rather than ntoh24(hdr->dlength) as datalen:

drivers/infiniband/ulp/iser/iscsi_iser.c:iscsi_iser_recv() {
    ...
	datalen =3D ntoh24(hdr->dlength);
	if (datalen > rx_data_len || (datalen + 4) < rx_data_len) {
    ...
	rc =3D iscsi_complete_pdu(conn, hdr, rx_data, rx_data_len);
}

For the 43-byte NetApp response described in the commit message, datalen
arrives as 44 while senselen is 43.  This check is skipped, datalen <
senselen + 2 triggers invalid_datalen, and the command still fails with
DID_BAD_TARGET over iSER.

> +			pr_warn_ratelimited("connection%d:%d: Truncating invalid sense length=
 %d to %d\n",
> +				conn->session->cls_session->sid, conn->id,
> +				senselen, datalen - 2);

[Severity: Low]
Can this use dev_warn_ratelimited(&conn->cls_conn->dev, ...) instead of
pr_warn_ratelimited()?

Other connection messages in libiscsi.c log via iscsi_conn_printk() on
&conn->cls_conn->dev, which already carries the "connection%d:%u" name.
Using pr_warn_ratelimited() drops structured dev_printk() metadata and
duplicates the prefix formatting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215120717.03d3=
1ace@endymion?part=3D1
