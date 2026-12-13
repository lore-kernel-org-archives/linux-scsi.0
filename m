Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129987;
	b=abK0rrcI35P8Eo24w59QHptDxx72jOfixkot+ehjFtpSzW9Kl3M+FpxhbdKWRBr+ZKgj
	 ArZQBmF8d3URN+2nMPjEWySJLXttohfWOKFI44SjGNxhPukSiGzqkenihaSCuiqmzSSkQ
	 eJry0NbZwqmjbwTzuxavN2Rn+3hcrvkB5hSK7SEXVcsT3TMbF4p2jlyuDhIskD+xirICz
	 Mr7wnutpQHz52FTHGju9P3YrqlMLEsmG6YHw7lz0q6nNbJs1vx9EuL4RP0+5bFbwAriN3
	 xX0Spu5zPxKuikw2STpXN/8ixsf73S8sy+2e9pQZxXYsCvxKGp8Me0ln/Ytom/Wy9Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9Mg8QRBpuztFQFp7Y5UHjlK0j02fAtfD0bzrkCB1J5A=;
	b=vATwEmTKzd0/iblTFcQP37gMAizESU2IEl57fq1/651UhLpF39FJ2v2/Yt10E5MPbVTR
	 aKPXl3oQ1yXHJfoMhsG+yG/oBn04kjpNJvJw5b3CqY+fQtQ791p/wvBCNjxFZLTP2gJpv
	 oJI1o5I+5PXlnKg2gXrdA0q568JBfLZ9L57IkbfVzBzgfP5T+b845Xq5No/Wl1ZaAtInZ
	 qvir0onObsUWYN04F0u3tzfmXz22T1bWClBg+Csevz9/RUJPDvOJzoxUEx+oA32sVvOrN
	 cF2GO3HoykFfjjv+xnVnLNcXPugBc+9CVLfg6ojnmKgmPaGF5v1Nf4+IfsbVFXyuV3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E/KYt+Gh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DE5606A327;
	Sun, 13 Dec 2026 02:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E/KYt+Gh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841281F01562;
	Sun, 13 Dec 2026 02:46:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129986;
	bh=9Mg8QRBpuztFQFp7Y5UHjlK0j02fAtfD0bzrkCB1J5A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E/KYt+Gh6CLYoromkB3pUldxMnKehtTltQ4InQWdcLoi4kCzTXRW91JsG66m7bMpM
	 ehmGM5CKLDU53a72RQdIPMZ4P3Mjc/EHiGPCf8jlQSfUc1H7h/sjxJF62FHme7PUub
	 DANhqz16QMqBUtuxe87QrZO7W3dS3+Agkhrv5eurX/H/dW5diqr+vH6qnFXUlwkVvU
	 ADaGYuHofV6ba/bmzEooxOufLsxoLOccOiBQ1Ht6VX+07GwxuWlwXdf++oUKHUsIYD
	 E6o4E3YpNwaBjvyqZZzWHKcGydYjk8FBGj2s/3wXCpWkW7pJ1D+JdMRehIF2MkF+Gv
	 uGMtR8yhb0nxg==
Message-ID: <sashiko-outbox-266239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7.5/scsi-staging] scsi: target: core: Reject SPEC_I_PT
 REGISTER of a registered nexus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261213023415.86861-1-bugs@stellman-greene.com>
References: <20261213023415.86861-1-bugs@stellman-greene.com>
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
Date: Sun, 13 Dec 2026 02:46:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: target: core_scsi3_decode_spec_i_port() leaks local
  pr_kref on out_unmap
--

commit 2cb79963584a1fc1e651c0301c4c6cd8abd508bf
Author: Andrew Stellman <astellman@stellman-greene.com>

scsi: target: core: Reject SPEC_I_PT REGISTER of a registered nexus

This patch changes core_scsi3_decode_spec_i_port() to return
TCM_INVALID_PARAMETER_LIST instead of skipping TransportIDs that already
have a registration on the target port.

> diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core=
_pr.c
> index 7b0a328766109..996397482aadf 100644
> --- a/drivers/target/target_core_pr.c
> +++ b/drivers/target/target_core_pr.c
> @@ -1731,7 +1731,7 @@ core_scsi3_decode_spec_i_port(
>  			dest_node_acl->initiatorname, dest_se_deve->mapped_lun);
> =20
>  		/*
> -		 * Skip any TransportIDs that already have a registration for
> +		 * Reject any TransportIDs that already have a registration for
>  		 * this target port.
>  		 */
>  		pr_reg_e =3D __core_scsi3_locate_pr_reg(dev, dest_node_acl,
> @@ -1741,10 +1741,8 @@ core_scsi3_decode_spec_i_port(
>  			core_scsi3_lunacl_undepend_item(dest_se_deve);
>  			core_scsi3_nodeacl_undepend_item(dest_node_acl);
>  			core_scsi3_tpg_undepend_item(dest_tpg);
> -			ptr +=3D tid_len;
> -			tpdl -=3D tid_len;
> -			tid_len =3D 0;
> -			continue;
> +			ret =3D TCM_INVALID_PARAMETER_LIST;
> +			goto out_unmap;
>  		}

[Severity: High]
Can jumping to out_unmap leak local_pr_reg->pr_reg_deve->pr_kref and its
configfs LUN ACL dependency?

Earlier in core_scsi3_decode_spec_i_port(), __core_scsi3_alloc_registration=
()
takes pr_kref on local_pr_reg->pr_reg_deve and
core_scsi3_lunacl_depend_item() adds the configfs dependency, while
tidh_new->dest_se_deve stays NULL.

In the out: cleanup loop, dest_se_deve is NULL for local_pr_reg, so the
cleanup skips core_scsi3_lunacl_undepend_item():

drivers/target/target_core_pr.c:core_scsi3_decode_spec_i_port() {
    ...
		kmem_cache_free(t10_pr_reg_cache, dest_pr_reg);

		if (dest_se_deve)
			core_scsi3_lunacl_undepend_item(dest_se_deve);
    ...
}

A PR OUT REGISTER with SPEC_I_PT naming an already-registered
TransportID now hits out_unmap instead of continuing.  The leaked
pr_kref makes subsequent LUN teardown in
core_disable_device_list_for_node() hang in wait_for_completion().

Setting tidh_new->dest_se_deve =3D local_pr_reg->pr_reg_deve when adding
local_pr_reg to tid_dest_list would release both on the error path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213023415.8686=
1-1-bugs@stellman-greene.com?part=3D1
