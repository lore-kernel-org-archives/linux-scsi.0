Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302613;
	b=PX2T0ZOWCR2jOCkP1w7jC4b4EdZkpYl26rirGMUPNqcRyXLQyVT9DEws29OpUSlswtT3
	 q9qUuoBUOVFd3iU5a+wYf3O3v1OolS/aeUC3liCtKunruXjpuwlFx4NOdpGoMdC39RHCK
	 zw7xEbpjeOblUVyPjPAS+MAY09928VXvwBhCyfvP0mEE8NOWxiixOg6x+L/teaTQUsZbR
	 fsVUQDuqEC1wLAA5ZIJK6d+MR9ZPAjNRzoiAhSxTjZL1vkBjBLVNSqRQmhZDaIFwd4/bT
	 zk9TwUXoiXvjJVY2PrTVKLeAOmGgF0OIPEcULh/V0eKKR6jHp8be3/zhBdbcEvfA75w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302613;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bBgNGzr9cQyBZvu/2OfhwToA9gSiV55szkXH/WpFV5U=;
	b=tXtgQb61b2Yl3tZMAiZGf0ios0r8iZuV0/NHq/nI+iteENVPU5CHsp/2kav2O0lAuT8g
	 Y5jf7/M/vJ9OWS4LMZ1HaR0ypvTLaF3+744KehD+9kvSVwhfUkv8uKpIvJmHBFFOxQ3oO
	 MObwfx9jyOLqrNYB3uPrMTfZDyqmWbVrf/1+0b/jel9w3LWsnZqJz0iihkUbyEARISmfv
	 Kp/YAx9vke9cQssZpdDfCBAJMSyPmFP7Okdf+CkOKDPvOkJ10wcxec8DeAE6FBSCm4y4w
	 3EOKtC1XKhLJ/8LMJol1YvnumenuJQlnEKhYmlvuR9+LDQ31PPmP1MEyf6TXT9C+PVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPYUwf7l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB94606A33F;
	Thu,  3 Dec 2026 12:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPYUwf7l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 621041F00893;
	Thu,  3 Dec 2026 12:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302613;
	bh=bBgNGzr9cQyBZvu/2OfhwToA9gSiV55szkXH/WpFV5U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HPYUwf7lsHU0MI5bjfQ3AV4ZJlwsVSHmPJ2ROb/Q5P6i4HX3IAkt7vNiRwcQRDsur
	 b3aShYuI75JhenEPY6rrO9WCVqTabazyiui1+2c5m+sjwhYfTxyuUv0sOS2GvS1Qvp
	 B0ZNxLQyQtdFBsCzTkfYvHwHzUc+7LzG1ZXqsR1Vjt918J5FqB4IJtLHkqlI56pSzG
	 uUuYbrG769eGBe/rMsw2OF6WT5tmY0AWm4IxWwtqxU73qIBHgm+DGCXuDAIIunZcgC
	 ajIDkVupqznla7FCBfF5sqe/t3KG98d7bs3weZDyEPNkt9KTeGbua5pPa+2jUXWB13
	 Mghi/5Ox2T/Hg==
Message-ID: <sashiko-outbox-247806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] scsi: target: iscsi: reject Text continuations that
 carry data
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261203-iscsi-text-double-listadd-v2-1-36ebee74657d@jamessawyer.co.uk>
References: <20261203-iscsi-text-double-listadd-v2-1-36ebee74657d@jamessawyer.co.uk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:56:53 +0000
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
- [Critical] scsi: target: iscsi: late reject in
  iscsit_process_text_cmd() races live cmd
--

commit 32cdbf151fa81a960d964a21d4f123dfe2121be1
Author: James Sawyer <james@jamessawyer.co.uk>

scsi: target: iscsi: reject Text continuations that carry data

This commit rejects iSCSI Text Request continuations (TTT !=3D 0xFFFFFFFF)
that carry a text_in payload in iscsit_process_text_cmd() by branching to
iscsit_reject_cmd().

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index 124ff269b8e75..f542098e5d877 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c
> @@ -2207,6 +2207,17 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, =
struct iscsit_cmd *cmd,
>  		}
>  		goto empty_sendtargets;
>  	}
> +	/*
> +	 * A Text Request with TTT !=3D 0xFFFFFFFF continues an earlier
> +	 * response and reuses the command found by ITT, which is still on
> +	 * conn_cmd_list. Only an empty continuation is supported; a new
> +	 * request must not be processed on that command.
> +	 */
> +	if (hdr->ttt !=3D cpu_to_be32(0xFFFFFFFF)) {
> +		pr_err("Text continuation with data is not supported, TTT: 0x%08x\n",
> +		       be32_to_cpu(hdr->ttt));
> +		goto reject;
> +	}

[Severity: Critical]
Can rejecting a reused command this late in iscsit_process_text_cmd() race
with the TX thread and corrupt or leak cmd->buf_ptr?

By the time this check runs, iscsit_setup_text_cmd() has already mutated the
live cmd in place and freed cmd->text_in_ptr.  iscsit_add_reject_from_cmd()
then replaces cmd->buf_ptr with a 48-byte kmemdup() buffer, writes
cmd->i_state without cmd->istate_lock, and re-queues cmd on the response li=
st.

An unauthenticated discovery initiator can pipeline a data-carrying Text
continuation while the TX thread is sending the prior Text response:

RX thread                         TX thread
iscsit_find_cmd_from_itt()
iscsit_setup_text_cmd()
  kfree(cmd->text_in_ptr)
                                  iscsit_send_text_rsp()
                                    iscsit_build_sendtargets_response()
                                      /* sets buf_ptr, up to 32 KiB */
iscsit_process_text_cmd()
  goto reject
    iscsit_add_reject_from_cmd()
      cmd->buf_ptr =3D kmemdup(...)
                                    iscsit_xmit_pdu(..., cmd->buf_ptr,
                                                    text_length)
                                      <-- out-of-bounds read (up to 32 KiB)

This causes a use-after-free of cmd->text_in_ptr in
iscsit_build_sendtargets_response() under ICF_SENDTARGETS_SINGLE, or a slab
out-of-bounds read or DMA map past the 48-byte kmemdup() buffer.

Even without a race, iscsit_add_reject_from_cmd() overwrites cmd->buf_ptr
without freeing the prior SendTargets buffer (leaking up to 32 KiB per PDU),
and on kmemdup() failure it calls iscsit_free_cmd(cmd, false) while cmd is
still linked on conn->conn_cmd_list.

If hdr->itt matches an active SCSI or TMR command (cmd->se_cmd.se_tfo !=3D
NULL), iscsit_add_reject_from_cmd() also calls target_put_sess_cmd() and
drops a reference it does not own.

On iSER, re-queuing ISTATE_SEND_REJECT reuses isert_cmd->tx_desc and
comp_work while a prior send or completion may still be in flight, and
leaving ISCSI_FLAG_TEXT_CONTINUE set in tx_desc.iscsi_header causes
isert_put_cmd() to keep cmd stuck on conn->conn_cmd_list.

Should data-carrying Text continuations be rejected before mutating the
looked-up command and without repurposing it through iscsit_reject_cmd()
(using iscsit_add_reject() in iscsi_target and cxgbit, and a fresh
isert_allocate_cmd() reject or connection reinstatement in isert)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-iscsi-text=
-double-listadd-v2-1-36ebee74657d@jamessawyer.co.uk?part=3D1
