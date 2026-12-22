Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973139;
	b=fEG5NmiYVrT14koVYYTkhOFlqiJYgZz9Dy3Ulix3q5CPGYfx46mEbeA/5dn6fI1htu3/
	 iOOiDhjGfbvC7/mR4KQKurKg/PvwD1jH/yk+xH0fDgT2hE+iZtqxyIbH4SfpS7M7XCsFb
	 OskCjcRGaL68IcP9JPQ++EwHN8+hIeegv83D30Jej3sHQ0hGWf+2vYhrWHvQXqtDN8Afv
	 g6SgbsGp/ADghOm87XnfRfVH5gP/9ObexWt1tz5sIC+EAUN+GEEQDDBQSQoxTEI+biLvC
	 65K14lLRepI7hzyaQ5UOQVlKHXhe4BQo5a0Bl7LKKYnrE75waW2uM9pXTPAsxJZdmCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973139;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jbaCHMFCmr+nuOICJe6xOZHINWS9VUMTPjWukA2a5QA=;
	b=twGNYvMD82OTib8NqT4ibILVywojJO7TXGH09VaD3FEtYPGNJEPdLB9Tkg5I3cIbL6GT
	 6w3AdhWQleeX3pTO/viOf4W29vkYIIbQ+LGN0ZLzkQVkg7IOY+tKNU5exlTSKIn4KJVvK
	 qsrBDyFH1vAkiNUJwHHM7BJlOjZb9rchuFBAnAQds83dFUmtvcLio8JGFM6FVY9CPJCad
	 TDFRdX2y23UsX9hgd1zPcbPyRrngLP0R6e0e2tFXFgfInlUEURSHtXVVa5Pv4HHIYv9Io
	 q83tDahYy6YgK7d6+swCUnXkqud9P7qCH691Oqk2xW7U9ndY3ybeu0iCsHzzQIoruLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVcUrLXR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA46606A31A;
	Tue, 22 Dec 2026 20:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVcUrLXR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA0C81F000DB;
	Tue, 22 Dec 2026 20:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973139;
	bh=jbaCHMFCmr+nuOICJe6xOZHINWS9VUMTPjWukA2a5QA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OVcUrLXRediSfcI1R4JHEt3d7OdiSncbzXoZMtBTRbApwnz5mNi9CdiJvIjzaawzm
	 CVuuysFbTT0/11+MW/yJ0s+At05e/Af4he9rtdiXziE8hK80XzGxnZXvwN1tauvnrj
	 H+B75zKvpgyjOycfhWgyrrJZkA0CkrCWg2I6TRlcu6DC0bxJoLAUm+eeiSvpUX3veZ
	 aLySpmT0Gs+cB15E8Pe1fKvUPPA9wcrgLt1jT5YtAWzxcBFiXBOeG8s6/XADo/Ofaj
	 A3IwyOAQnzQL+wHX/th+YS2noFk/8p4rXIyfGw31lOo+mcO5GzRFBRX0HlxVoRL/Sk
	 WgVkJOsqU1PVg==
Message-ID: <sashiko-outbox-284983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] scsi: target: core: Fix LUN ACL dependency leak in
 SPEC_I_PT REGISTER
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ciro Iriarte" <ciro.iriarte+software@gmail.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <599c6297-f852-4ba5-b2ba-b32a82fff68a@gmail.com>
References: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
 <599c6297-f852-4ba5-b2ba-b32a82fff68a@gmail.com>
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
Date: Tue, 22 Dec 2026 20:58:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: target: EBUSY rmdir race in
  core_scsi3_decode_spec_i_port()
--

commit bbb73bd52fac61c9c3692dbb56647cf2bb1b87e4
Author: Ciro Iriarte <ciro.iriarte+software@gmail.com>

scsi: target: core: Fix LUN ACL dependency leak in SPEC_I_PT REGISTER

This commit records the receiving I_T nexus's se_dev_entry in its
tid_dest_list holder, drops the se_lun_acl configfs dependency on the
SPEC_I_PT success path, and unconditionally undepends dest_se_deve on
the failure path.

> diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core=
_pr.c
> index 7b0a328766109..74b201511cae0 100644
> --- a/drivers/target/target_core_pr.c
> +++ b/drivers/target/target_core_pr.c

[ ... ]

> @@ -1831,14 +1837,20 @@ core_scsi3_decode_spec_i_port(
>  		memset(i_buf, 0, PR_REG_ISID_ID_LEN);
>  		core_pr_dump_initiator_port(dest_pr_reg, i_buf, PR_REG_ISID_ID_LEN);
> =20
> +		/*
> +		 * __core_scsi3_add_registration() drops the dest_se_deve
> +		 * pr_kref, but not the configfs dependency taken by
> +		 * core_scsi3_lunacl_depend_item(); drop that one here.
> +		 */
>  		__core_scsi3_add_registration(cmd->se_dev, dest_node_acl,
>  					dest_pr_reg, 0, 0);
> +		if (dest_lacl)
> +			target_undepend_item(&dest_lacl->se_lun_group.cg_item);

[Severity: Low]
Can dropping the configfs dependency after __core_scsi3_add_registration()
cause a concurrent mapped LUN rmdir to fail with -EBUSY?

__core_scsi3_add_registration() puts deve->pr_kref, which wakes
core_disable_device_list_for_node() during mapped LUN unlink before
target_undepend_item() decrements s_dependent_count:

CPU0                               CPU1
core_scsi3_decode_spec_i_port()    configfs_unlink()
                                     ...
                                       core_disable_device_list_for_node()
                                         kref_put(&orig->pr_kref, ...)
                                         wait_for_completion(&orig->pr_comp)
  __core_scsi3_add_registration()
    kref_put(&deve->pr_kref, ...)
                                         <wakes up, unlink returns>
                                   configfs_rmdir()
                                     sd->s_dependent_count !=3D 0  <-- -EBU=
SY
  target_undepend_item(...)

Calling target_undepend_item() before __core_scsi3_add_registration()
matches core_scsi3_lunacl_undepend_item() and closes this window, since
__core_scsi3_add_registration() does not use deve->se_lun_acl and
vfs_unlink() keeps the directory locked until pr_kref is dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/587aaf39-8803-4dd9-=
b42d-a132f4a2fae5@gmail.com?part=3D2
