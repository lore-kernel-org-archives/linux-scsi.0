Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080945;
	b=XgSH0Orla3d705M2duwud7xDlFR0gShOGiDKflkegRn0aN/50OQoq6dMbnMtxJuiDFmu
	 DiYBoDt7G4zgdp/G2TAdzmQKvt77pz0nASVqPi+/HTOMO3hKlgHavtQvjh1wrFWgvX9uT
	 qi5VlaG7VRG54e3IyxD8RhAdShzYkUynNN6GBa5W+4OSfYCS4xIjNfXGREYDycP5zuVq4
	 ZttAUkfExoQeqfAUGijarMQMQ2DTQe3E3hocrq827q+avhIEgOrCP2N+FRSRWEjZQicdl
	 C1T2DysITTK1tWzltHwooyfQByUD8MrcFd2eYZ/gwWxSuvx/n9s3/Bd2c2hrlBP2H7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=of5V+QJXRy6xU9aNhmlOyg1jl683ROHjCN/EpwWxn28=;
	b=HqheHE2YYHOKk/bJYh5AFUm/4Ej8aGZgUOdvTG3MlzOwYh/QuPocFSVc5QlNAZv8CDkW
	 EIXHbZvKApyorlOV/Z4p376Gyi/F4y/nknZoLWmfpyuyNTTEHCmuV3vFAW5XP17aONXzh
	 7iOOJ6Rt1Hn2OB04QWgdoqo6Qb34Qn7xJuQGrfMLrM/TVjDdzCr1eUaQP3Y5+Hku2+1BR
	 HxN/RUBzL4oJ3Ur6kuOlTS003v9RN358YE7AzZgV2+Pk9zi9DbuythZJgc4suxAAj9IgK
	 wX76devhcTUECQsBRSTpr+4XjcdWoh+gFolb7q4ozEpuElEmVUTGFETtCXhF16W3WDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9MPPmWn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB9D606A31A;
	Mon, 30 Nov 2026 23:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9MPPmWn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BB6F1F00897;
	Mon, 30 Nov 2026 23:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796080945;
	bh=of5V+QJXRy6xU9aNhmlOyg1jl683ROHjCN/EpwWxn28=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b9MPPmWnxAb2UYO83T9/EUEheAKWBtAoZerzjjY8Jy06IDaZ5xV4cbQHGNTeCHMIU
	 r12K7TgL7SjYbH4QVsD3m0i7hvQipot4kjme19Pne2igR3CYE1QSFSbregKabFaVbk
	 Fo+m+fnUgRVnZvxUIIW47ErKIHe3Xl47A13Hjc6jOutMGBM6DHVWqpEgTevCy6ik0z
	 2iKrirXwCENEbRskD204KL4hWzrUz5X3i6nJjCd4iU4q2VmeJwl31hgxrZSAUFTl3t
	 ORyoaFyqwgZnt+Q4f91XBI8ksPx1J1QxZ5Axtl1b98O0LvAzMck4ZIGzG+mLsEUXk7
	 zQ8m4frmscyyA==
Message-ID: <sashiko-outbox-242218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 6/9] virtio-fs: honour isolcpus=managed_irq in queue
 mapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Tomlin" <atomlin@atomlin.com>
Cc: linux-scsi@vger.kernel.org, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261130230343.377682-1-atomlin@atomlin.com>
References: <20261130212830.373057-1-atomlin@atomlin.com>
 <20261130230343.377682-1-atomlin@atomlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 23:22:24 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] virtio-fs: missing Fixes trailer for commit df28040c7f24 in
  commit message
--

commit 524a14beaeac0d9e4298f3fd21d32da2204b0069
Author: Aaron Tomlin <atomlin@atomlin.com>

> virtio-fs: honour isolcpus=3Dmanaged_irq in queue mapping
>
> Since commit df28040c7f24 ("virtio_fs: store actual queue index in
> mq_map"), fs->mq_map is zero-initialised to 0 (VQ_HIPRIO, the
> forget-only virtqueue) while virtio_fs_map_queues() populates entries
> only for CPUs in get_vq_affinity(). When isolcpus=3Dmanaged_irq restricts
> managed interrupt affinity to housekeeping CPUs, isolated CPUs remain at
> VQ_HIPRIO; requests submitted from them are treated as forget objects by
> virtio_fs_hiprio_done_work() and freed via kfree() without calling
> fuse_request_end(), corrupting slab state and hanging the caller.
>
> Cap fs->num_request_queues to the HK_TYPE_MANAGED_IRQ housekeeping CPU
> count when enabled (or num_possible_cpus() otherwise), use
> group_mask_cpus_evenly() in the software fallback path, and spread any
> unmapped possible CPUs across active request queues so every possible
> CPU maps to a valid VQ_REQUEST queue.
>
> Acked-by: Frederic Weisbecker <frederic@kernel.org>
> Acked-by: Marco Crivellari <marco.crivellari@suse.com>
> Signed-off-by: Aaron Tomlin <atomlin@atomlin.com>

[Severity: Low]
Since this fixes the unmapped CPU queue mapping introduced by commit
df28040c7f24 ("virtio_fs: store actual queue index in mq_map"), should the
commit message include a Fixes tag?

  Fixes: df28040c7f24 ("virtio_fs: store actual queue index in mq_map")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130212830.3730=
57-1-atomlin@atomlin.com?part=3D6
