Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878939;
	b=apQojODulQkLBR9LUL6NbOrVf0B8wDg2l9P/mZbZA7c0WVZ82dkaMB8eccEDMy4CcqqJ
	 0AcIwTd/6gVTr8UBr2HrOw48qmJM3Z8/V0Q5Cuw8U1zjtHYBZb8wFZj4Lf7UZv95Jra0l
	 BzH9QNSh3uxYa/Wp/qYRpSPgCS9uPecdiM/nJ6pYzpoIbN+6+kNpwBR7sCiuOJIZ6UBSB
	 ihWE3VQ6ZDDCTk2toEAGfKkG/BcEfGfN8fDZTzS3Gm9V5Bbfv4A1rKAF32rHBG71d8Xso
	 eNt0pL4td63B1Ek3fYWecK+q/bRVNBj2XKTqy3I/RmDxGCi9RwZZwtKYwZjq70MVPsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+0vLr9xK17DtyNQ32LgGjYCmIRRR9+Q5hTrQlPFKDdo=;
	b=fA7Uwwqdmwplq8IMbJYn5R+lW8aWz6/17cM0HWT7FJnL+M1GybIi6mnvyWtukjDOqnmf
	 WETzQv6+73ZhYbZMbC60gtqQpYe4MmjybYe8I6nbbuWWZ+HDvsnez/iNAbIDUjhWGIz8s
	 vvdDpu63blu7PcKyqGBcoHrGDpTPdmnTiKPGM3So1dU4RVltOfCGdMTl6VxvcO8GWJd4i
	 b8mip1un0giTRy2SpqF98Q8qqMlCwmAP+w/q9KSUPT2C2GRmLpxSRrqdBr925/IdecNIO
	 RqsLMU+Bhad2dBh98fY+wXvW+hHMszDvcSff8oOC/RdHjMP4Q/Vok+ahXtXUbqvywlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzGs+wgp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B785260894F9
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 18:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzGs+wgp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EC511F01545;
	Mon, 21 Dec 2026 18:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878939;
	bh=+0vLr9xK17DtyNQ32LgGjYCmIRRR9+Q5hTrQlPFKDdo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SzGs+wgpSwV3v64d/6rMQ5rfvmJWQuzp5/M04o81taFp5oFnucfoAQm54hXw08JQl
	 Oip/lk5hxsOxGj1H0HB3+p/kZ6YTOoJQQD0v5Ng/mm5RFtdjPOAoY+iCCXuCJc/Xuy
	 jHAY5GXXQFDQmBt7xR/26L4U4L3gdKFzuX+ZcUZUbN0t1WtdXQrJ4JhXZbCvF+AaLs
	 Ood67BHRh2ojn7sIDUqDSZieqy5QIBamj0GDygi6IZVALoXI0MA80UzrnblrYIBPsb
	 Ljld1bPzZRc5uqW3o9Ed9Bj9raQoCviF+CWg3HWfAoZp52AUv1gtOm+r6o4w2D8iFs
	 oZDGENG4qX2RA==
Message-ID: <sashiko-outbox-282573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] scsi: mpi3mr: Fix SAS PHY cleanup in
 host addition error paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261221171316.1184659-569-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-569-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:48:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: mpi3mr: NULL deref in mpi3mr_update_links() on host add
  error
--

commit ff2ecf70f5c34e4a30af19dbf7d012a329945900
Author: Ranjan Kumar <ranjan.kumar@broadcom.com>

scsi: mpi3mr: Fix SAS PHY cleanup in host addition error paths

This commit adds a cleanup path to mpi3mr_sas_host_add() that deletes
registered SAS PHYs and frees the PHY array on failure, and checks the
return value of mpi3mr_add_host_phy().

Link: https://patch.msgid.link/20260916082705.44712-10-ranjan.kumar@broadco=
m.com

> diff --git a/drivers/scsi/mpi3mr/mpi3mr_transport.c b/drivers/scsi/mpi3mr=
/mpi3mr_transport.c
> index 232af978d7372..20ef45091a3bc 100644
> --- a/drivers/scsi/mpi3mr/mpi3mr_transport.c
> +++ b/drivers/scsi/mpi3mr/mpi3mr_transport.c

[ ... ]

> @@ -1306,6 +1308,17 @@ void mpi3mr_sas_host_add(struct mpi3mr_ioc *mrioc)
>  				le64_to_cpu(encl_pg0.enclosure_logical_id);
>  	}
> =20
> +	goto out;
> +
> +out_free_phy:
> +	for (i =3D 0; i < mrioc->sas_hba.num_phys; i++) {
> +		if (mrioc->sas_hba.phy[i].phy)
> +			sas_phy_delete(mrioc->sas_hba.phy[i].phy);
> +	}
> +	kfree(mrioc->sas_hba.phy);
> +	mrioc->sas_hba.phy =3D NULL;
> +	mrioc->sas_hba.num_phys =3D 0;
> +
>  out:
>  	kfree(sas_io_unit_pg0);
>  }

[Severity: High]
Can resetting mrioc->sas_hba.phy to NULL here cause a NULL pointer
dereference in mpi3mr_update_links() on this tree?

When mpi3mr_sas_host_add() fails after mpi3mr_alloc_hba_port() (for
example, if mpi3mr_add_host_phy() fails), out_free_phy frees
mrioc->sas_hba.phy and zeros num_phys, but leaves mrioc->sas_hba.sas_address
at 0 and the allocated hba_port on mrioc->hba_port_table_list.

Back in mpi3mr_report_tgtdev_to_sas_transport(), the void return is not
checked.  For a direct-attached device, mpi3mr_get_sas_address() returns
sas_address_parent =3D=3D 0, mpi3mr_get_hba_port_by_id() finds the retained
hba_port, and mpi3mr_update_links() is called.

Inside mpi3mr_update_links(), __mpi3mr_sas_node_find_by_sas_address()
matches 0 =3D=3D 0 and returns &mrioc->sas_hba.  Without the phy_number
bounds check in this tree, mr_sas_phy->attached_handle =3D handle
dereferences NULL under mrioc->sas_node_lock with interrupts disabled.

Backporting f67caaa2521a ("scsi: mpi3mr: Fix out-of-bounds phy array
access on link change") as a prerequisite would prevent this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-569-sashal@kernel.org?part=3D1
