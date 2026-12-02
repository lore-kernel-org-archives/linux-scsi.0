Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230983;
	b=qNBLqBJbop/cBRQKWPLIDcsnjbWbRQ0Lnuherts19CQM+Q4ZVhRgFl+FBKPzXGpLs5yZ
	 O2d5nxP1DN7NgS038zCP1qlRovO4HDXQUFHs3n8JyvHlAIqb/34WuYZVrFQsyqkSD2zj9
	 K76V1uF9YgQIR1cdob41k7SwtjRCfcwSCqs5jQb4lGqxbVZT9cwxb+Q9TjbdVR/AKl+ap
	 ANSGC5q+KNJN5OSwEmUg5AiD4OK7KMyEfgTbyRvwe1b4lvBKCWKo5xJuH4GbiAAoAMEzH
	 AlXU6gj9lWYcXawpLXGykaJSDpYrqoTmaehwJ3vCCOwtfHnNBFoEULH6cJW3Zm1vAdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ks583E74EwEeHAPJ0K1xCHaRU+imoyXeaL1kB39P278=;
	b=dVi6KBgsFSzFaCagoQMi8WuIncWa40UY/tYcVZCJ8ksA6XDVLtC8ZoU91oesbJAOIPdN
	 WT+LykHmwS2ARoM0c/XKxG00Vp0y2AfUw+z43cMuVUaqWmHUEDVzxq3V1gtrcN6AUhctD
	 XbKK9YjoHPaVksASPywJW/N+fZeYDi5sZdUuOO9khsjb+KK9lVPu/azQHdZgsd7m5emZT
	 CM2vZXkxVzrk5IOCTIl/3CDTxN2/NfqPMr7A0JrjoC2vvzaYekKFZ4A/CZaIaUw/iuBeL
	 QN3D2r3IaXckA1pIA3zE6WV5aGSlPNYV3K26x3IYLcqA+Bhq5L+cC2U+2DxmVbrChBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsdPyhkf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A40606A31A;
	Wed,  2 Dec 2026 17:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsdPyhkf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A15951F00893;
	Wed,  2 Dec 2026 17:03:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230982;
	bh=ks583E74EwEeHAPJ0K1xCHaRU+imoyXeaL1kB39P278=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WsdPyhkfsNZKng2y034kgF3LhZVSS4Z5efbMFq6G98bc/zFdd50Iigp92MGC3+qZB
	 ujmWxyEuhmpCuXRhyKWfRWT5kVDkVJuc2J8Yx7jw48z2ov4w1Y8R83DjhNsGlwQHgE
	 /4pNURucRSzDXopbrWybrnyhkjDiZP6yKLdd9hZkPNAvPZFMQoYURbwAIx3ATWEvxn
	 NfkvF3H81Veo1kvrUQRIdIsbuOdyEJGS6fYTPO1v0CB9gpAE2MrxgDWu33Lc7zLJQ2
	 U/zhrUBsOVlxeEo/0CUHv6H6q/OvVNCR8tofnz44JhVyH+Efmdn25OxmSH5etark2I
	 NtVDUahMZscuA==
Message-ID: <sashiko-outbox-246280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 scsi-fixes 1/2] scsi: target: iscsi: Reserve tags on
 standalone Rejects
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261202164950.49838-1-bugs@stellman-greene.com>
References: <20261202164950.49838-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:03:02 +0000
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
- [Critical] scsi: target: iscsi: iscsit_find_cmd_from_itt() matches
  Reject RESERVED_ITT
--

commit 0c7a31e09b4e80ec4c1b3312cdddc1bc8f4f0667
Author: Andrew Stellman <astellman@stellman-greene.com>

scsi: target: iscsi: Reserve tags on standalone Rejects

This commit sets init_task_tag to RESERVED_ITT and targ_xfer_tag to
0xFFFFFFFF on standalone Reject commands in iscsit_add_reject() so they do
not stay zeroed on conn_cmd_list.

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index 2b4956f46c132..359c66d1051ab 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c
> @@ -797,6 +797,8 @@ int iscsit_add_reject(
> =20
>  	cmd->iscsi_opcode =3D ISCSI_OP_REJECT;
>  	cmd->reject_reason =3D reason;
> +	cmd->init_task_tag =3D RESERVED_ITT;
> +	cmd->targ_xfer_tag =3D 0xFFFFFFFF;
> =20
>  	cmd->buf_ptr =3D kmemdup(buf, ISCSI_HDR_LEN, GFP_KERNEL);
>  	if (!cmd->buf_ptr) {

[Severity: Critical]
Can an ISCSI_OP_TEXT PDU with hdr->ttt !=3D 0xFFFFFFFF and hdr->itt =3D=3D
RESERVED_ITT match this Reject command via iscsit_find_cmd_from_itt() and
cause the same use-after-free on cmd->buf_ptr?

When hdr->ttt !=3D 0xFFFFFFFF, the ISCSI_OP_TEXT handler looks up hdr->itt
without rejecting RESERVED_ITT or checking cmd->iscsi_opcode:

drivers/target/iscsi/iscsi_target.c:iscsi_target_rx_opcode() {
    ...
	case ISCSI_OP_TEXT:
		if (hdr->ttt !=3D cpu_to_be32(0xFFFFFFFF)) {
			cmd =3D iscsit_find_cmd_from_itt(conn, hdr->itt);
			if (!cmd)
				goto reject;
    ...
}

If the initiator follows a non-fatal Reject (such as an oversized
Data-Out) with an empty non-immediate ISCSI_OP_TEXT PDU carrying hdr->ttt
=3D=3D 0, hdr->itt =3D=3D RESERVED_ITT, and hdr->cmdsn < ExpCmdSN,
iscsit_process_text_cmd() overwrites cmd->targ_xfer_tag on the matched
Reject command and passes it to iscsit_sequence_cmd().  Because CmdSN is
lower than ExpCmdSN, iscsit_sequence_cmd() queues the Reject command onto
conn->immed_queue_list with ISTATE_REMOVE, freeing cmd->buf_ptr on the TX
thread before iscsit_response_queue() sends the Reject PDU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202164950.4983=
8-1-bugs@stellman-greene.com?part=3D1
