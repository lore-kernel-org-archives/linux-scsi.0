Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786523;
	b=I73BL7ABM/ygvntwHmX2D2ksL59e86vbaWzNkQRu7Kfi8MhDDmanzulVC1hwhAI+ySjJ
	 DafCSu2fAmCVmeKROG4cPCzERi0pZ5zFRnY/nQa/fiea0q0ZI84utS9e5siWYcZvo3XtO
	 0zOG6DVt3dzaM3SvghLzlzazb3qYMZ0gL/OFfqZWYAYsNVLrNsIEtQaVl1gYBCL75ROWp
	 PURXKzxFH95yWV12cyWZopDyByOmzwisoRwZbfaiDm7vjmhaBKjm4T7/Cct22e3lwajim
	 i3gbgFLBSV80QWcCFz0+eLNkjAbzkKqtxrf65sKdXjaF/+gm0+MpJLVW8GcWoyLgU1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bW6lsh7+zsgS2F2Ti7B6C1rEMJcWMtEbFiJ2jYQTwWM=;
	b=PRJLn2eV970T2DysJxNzSdRJ8ZKZ/ZCy+jPYpQcgOKxsSvF1e6f3aZeaq3IXBzHcFOS9
	 62pp6+D/iM3nth8ypZw08M5QN8tsQaze8MYrrrXmzBChKrPt6tX7/VI+hwIBKNWYyiNPE
	 hOAkJ62xi5rsCN+7auojStorKmNJGP0jczCGXa/f8bTRXsP8trNNZHCKxB6PMvqr2JsJz
	 n9nM7r3BrbVQvJYRCzzMkKqmQYSrSuYmQ79FUCMyk269VFnOb8rLIXLVUBNqERiUHL3xM
	 Ik2KxBtlKP3vlyPcr03DcLx8dbhha0al1QzoxfD7G68pRwj5XGo3a1zsgLBQVeT5C4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTcCe7W9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F6A606A682;
	Wed,  9 Dec 2026 03:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTcCe7W9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E73E11F00A04;
	Wed,  9 Dec 2026 03:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796786523;
	bh=bW6lsh7+zsgS2F2Ti7B6C1rEMJcWMtEbFiJ2jYQTwWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bTcCe7W9j2OjjazXDwztSKDDIHyqatq8yO+46Nfr18cwwvrEYrPsZa+Eg0qKiu+Si
	 aJnm3CsDe5LZYGkobzTv4Es1rIFf69DA6E8aGeTiQXhsBDcK1QP/94HDrYKHsf+jaB
	 QLh3Aj8wgKIiuYpHsGZe4Gh0jxlaN5kMbpgkQnINNLkDep7kIQ7MjIPN7FCaXxXnf2
	 9UlZQRrf4Pth1jRLn5hRdMObLVcZfN2Bytl3LyGZUPe8Ou0tGfPP23pH6TXpI+JA7O
	 C9jeH3Hfon1smJN6zq7GFYI8Zo/8TIQOBo+wy3tQ13QKLGPo/C9MUkzwcm8adtmBx4
	 Yh/U2FS525C3w==
Message-ID: <sashiko-outbox-257969@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] scsi: target: iscsi: free the previous part of a
 SendTargets response
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tw6FzIFBlcmVzdHJlbG8=?= <tomas@solveintelligence.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, linux-rdma@vger.kernel.org
In-Reply-To: <20261209025542.89773-4-tomas@solveintelligence.com>
References: <20261209025542.89773-1-tomas@solveintelligence.com>
 <20261209025542.89773-4-tomas@solveintelligence.com>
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
Date: Wed, 09 Dec 2026 03:22:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] RDMA/isert: missing smp_load_acquire() in
  isert_wait_text_part()
- [Medium] isert: missing smp_load_acquire() in isert_wait_text_part()
--

commit e8ce55bb4973ee7c421a680f6708012a4de4c778
Author: Tom=C3=A1s Perestrelo <tomas@solveintelligence.com>

scsi: target: iscsi: free the previous part of a SendTargets response

This commit frees the previous cmd->buf_ptr in
iscsit_build_sendtargets_response() before assigning the newly allocated
buffer for the next part of a multi-part SendTargets response.

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index c43bb44973337..3b4681400fcb2 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c
> @@ -3481,6 +3481,8 @@ iscsit_build_sendtargets_response(struct iscsit_cmd=
 *cmd,
>  	}
>  	spin_unlock(&tiqn_lock);
> =20
> +	/* The previous part of the response has been sent. */
> +	kfree(cmd->buf_ptr);
>  	cmd->buf_ptr =3D payload;
> =20
>  	return payload_len;

[Severity: Medium]
Can kfree(cmd->buf_ptr) and isert_create_send_desc() reorder before the
previous DMA unmap on weakly ordered architectures?

This kfree() relies on isert_wait_text_part(), added in commit "scsi:
target: iscsi: only continue a Text command that is waiting for it", to
ensure the previous part was unmapped by isert_completion_put().  Both
isert_do_control_comp() and the error path in isert_send_done() publish
that cleanup with store_release_wake_up(&isert_cmd->text_in_flight, false),
but isert_wait_text_part() reads the flag with READ_ONCE():

drivers/infiniband/ulp/isert/ib_isert.c:isert_wait_text_part() {
	return wait_var_event_interruptible(&isert_cmd->text_in_flight,
			!READ_ONCE(isert_cmd->text_in_flight));
}

wait_var_event_interruptible() evaluates its condition on the fast path
without a lock or memory barrier, so there is no acquire barrier pairing
with store_release_wake_up().

CPU0                                  CPU1
isert_do_control_comp()
  isert_completion_put(...)
    ib_dma_unmap_single(...)
    tx_desc->dma_addr =3D 0
  store_release_wake_up(
    &isert_cmd->text_in_flight, false)
                                      isert_put_text_rsp()
                                        isert_wait_text_part()
                                          !READ_ONCE(text_in_flight)
                                            (fast path, no acquire)
                                        isert_create_send_desc()
                                          ib_dma_sync_single_for_cpu(
                                            tx_desc->dma_addr)  <-- stale
                                        iscsit_build_text_rsp()
                                          kfree(cmd->buf_ptr)

Because no shared lock is taken between isert_wait_text_part() and
kfree(cmd->buf_ptr), on weakly ordered architectures (such as arm64,
powerpc, and riscv) isert_create_send_desc() can observe a stale
tx_desc->dma_addr and kfree(cmd->buf_ptr) is not ordered after the DMA
unmap.  Using !smp_load_acquire(&isert_cmd->text_in_flight) in
isert_wait_text_part() would complete the release-acquire pair.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209025542.8977=
3-1-tomas@solveintelligence.com?part=3D3
