Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778361;
	b=xclQC2dBA7Pk1p+SEWibASS1/FIEKXfBm2DT2JJmMWYo6XwuTE1eTa4AC0mTo9S+mlRA
	 LKNOufl9JuQxVOFoB7m2E5jx6CClYjbQB/KiJWfsuK5S0NyAHyiA3O77uvxNRQrjftAcN
	 juhJDmETgoznjbtlO0CmuFuyGdHDgaEJTzgmzplmmRaANQTaOrPAN/o8Md11zEa8RjIUM
	 biyAvDx3wacLuXZ3BChc949dxftgZ6663TVJP6rSKRJaIHDR9rjSfl2CFMGYV7tEXwkGQ
	 SwAMv6POqWh9aDWjSUVBE3VxASLgj4EeWXte8aFRp60TfrM10PsHXgEtXctJ44iJbSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4UApgQtwrEDRHw1knRt0QQvBfX5l/VRIaLu4iJ0Xgaw=;
	b=GF7rhPXOQ1ARa3ytsccEO5B9ni/PUTELmzZ4Un7PqdrjScVefidbx8LUtfFNvudARost
	 umpZQmL+ZI2UenmfuLaXDAZtESZTVk5Sw6NwrWsYYzr0obCToJYtpA6v0uwKeUMypi1xJ
	 mZp+ACwHOKRrOJCN3oqZyaQbGwD3VzcrawAfF7py6RSSwyrHzKGFmZ3FVu721/YoOcu4y
	 AqZRGNACxIPytR477WxATY1RZQ/D8NPh97XgpbYYaSdp4UyxaKYOEy6Mla3peBAEXDCM9
	 4grYH59g6bcOfgsZGj73rhAIQiyIJpcqPUBqw7tXZU1+t2UeZYT/prrb0olDmODU1tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brm48B3V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA38606A31D;
	Wed,  9 Dec 2026 01:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brm48B3V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2920E1F0092B;
	Wed,  9 Dec 2026 01:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778361;
	bh=4UApgQtwrEDRHw1knRt0QQvBfX5l/VRIaLu4iJ0Xgaw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=brm48B3VKLy+q03kWt2303A3QU8rwz+9hVUFKZgtOapgbnrHhqJWD0kQEZplfP8qx
	 wbqbR6wPdaz4fWJjEJ4rg20FWdqNigZMUZt9JYwloMoJimngGOERAQN5dlnEj8y40l
	 dlqoU/z22ynJ5N3T6agMfB9wmyyVh0CFk/tPXOHXfKh/NH7vg5dHesLZMisQSUAkJX
	 tHfRIVBvBmlTT3FYQKHxfwpDh3mcndCM5qIJvS1MDCymsad+zerUZWxd6piqYRJuiP
	 8/v8Onp4Ps58GOzxNB7niZbetsLwGUKFE9jWqcf4g6xFCKdPdj6WkLI7dZ7YtGzRzg
	 4kpP8Lr8cDK5A==
Message-ID: <sashiko-outbox-257754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] scsi: target: iscsi: free the previous part of a
 SendTargets response
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tw6FzIFBlcmVzdHJlbG8=?= <tomas@solveintelligence.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, linux-rdma@vger.kernel.org
In-Reply-To: <20261209005237.41766-4-tomas@solveintelligence.com>
References: <20261209005237.41766-1-tomas@solveintelligence.com>
 <20261209005237.41766-4-tomas@solveintelligence.com>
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
Date: Wed, 09 Dec 2026 01:06:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/isert: kfree() of DMA-mapped cmd->buf_ptr racing
  isert_do_control_comp()
--

commit 93d1cafb4ee98654e2693b07c03fb0caa520ab95
Author: Tom=C3=A1s Perestrelo <tomas@solveintelligence.com>

scsi: target: iscsi: free the previous part of a SendTargets response

This commit frees cmd->buf_ptr before overwriting it with the newly
allocated payload buffer in iscsit_build_sendtargets_response() so that
earlier parts of a multi-sequence SendTargets response are not leaked.

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index 9825f30c95fe2..fe2e1581dcf44 100644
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

[Severity: High]
Can kfree(cmd->buf_ptr) free a buffer that still has an active DMA mapping
on iSER?

In drivers/infiniband/ulp/isert/ib_isert.c, isert_put_text_rsp() maps
cmd->buf_ptr into isert_cmd->pdu_buf_dma and posts an asynchronous RDMA
Send.  On completion, isert_do_control_comp() sets cmd->i_state to
ISTATE_SENT_STATUS without cmd->istate_lock before isert_completion_put().

Because the initiator already received the first part, a continuation Text
Request can arrive and build the next response part in that window:

CPU0 (isert_comp_wq)                CPU1 (rx / iscsi_target_tx_thread)
isert_do_control_comp()
  cmd->i_state =3D ISTATE_SENT_STATUS
                                    isert_recv_done()
                                      ...
                                      iscsit_find_text_cmd_from_itt()
                                    isert_put_text_rsp()
                                      ...
                                      iscsit_build_sendtargets_response()
                                        kfree(cmd->buf_ptr)  <-- DMA active
                                      isert_cmd->pdu_buf_dma =3D
                                        ib_dma_map_single(...)
  isert_completion_put()
    ib_dma_unmap_single(...)  <-- unmaps next in-flight Send

Freeing cmd->buf_ptr before ib_dma_unmap_single() triggers DMA-API
violations and IOMMU or swiotlb corruption.  Overwriting pdu_buf_dma and
tx_desc.iscsi_header in the same window also leaks the old mapping, unmaps
the next in-flight Send, and lets isert_put_cmd() free cmd prematurely.

Unmapping isert_cmd->pdu_buf_dma and finishing the tx_desc.iscsi_header
check in isert_do_control_comp() before setting cmd->i_state under
cmd->istate_lock would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005237.4176=
6-1-tomas@solveintelligence.com?part=3D3
