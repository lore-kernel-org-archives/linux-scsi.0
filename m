Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874925;
	b=kczlA01ifmP1OE6AbPNuiaMGP0ngGx/e3YZ4Gi3UuTIAkI1N68QOuubiM4rzaqVBJI9p
	 H0fX04FILEULwg8OIZoXz8O9Bed/6SSggM1PB7ixF+6otRHYVg1qEClqKcLPgKmNHpzh4
	 QF5afnpd85ms1PjQUtqwOodVJXsinsRmSb8zlbBU3E4l/LNKU21iCRkAigVOSySo9AvjD
	 AgUQTUOVacK8k1DlO7ZqwIcMR01+3f+g3GzNZUrSey2xGY3dFiUxPDmot9SEZIW9niho/
	 DwghrQ9RcBbM9h6KikUjCUlGLId/+8RMFHNor1NtsWhA11PIrLdKGd8zYCQ01nfs8LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lOTptHWlfFJiK0gRE45tTOwQCiDUnrvcxz2m3GyZ1DA=;
	b=wfieSFNYGehMXBisNe/8rpryidS2u22TchW5akCWBUygNZu/6rRm0m+KP9f7myhuOmtt
	 nYus0DT7EKGkz1VlBKekz9YG7+bBnopxB0tz8L7XhU+O+aQ1aXuHNRIW394+BhkpKUQGb
	 g4Sqn61yAorRGKrVqExoaPXwA065BQJ72P2FX5UWf5KidF9tz1SXxUlVC2lYCejg6FShm
	 shYRzu4TYAS57qafyfOm03TdLfB1/u534pB37yeww8tDwAizEt5wY9UflMqVWZoFiwktq
	 NLetthkqAn7gM+ugjF+yI0kzNVwgJrAlmhE1LoNBonjkqFf9gifRLHcyNP+dsK4VS3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cQnlEIq/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FB860C2894;
	Mon, 21 Dec 2026 17:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQnlEIq/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6ADB1F000DB;
	Mon, 21 Dec 2026 17:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874924;
	bh=lOTptHWlfFJiK0gRE45tTOwQCiDUnrvcxz2m3GyZ1DA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cQnlEIq/02aIK/NgQDVc6DEv6GNEAVv0dqaappz4m+3nACFd2X7f76g9PpsVOU50x
	 cvpo46DHg9KHI5Oi+qy+IMCw13kpeVoANOaz9TBbeIdAAeQmim6nb6mct/f3H394CX
	 AlQRnap3Q89gn9aTbWXvM64NN+LxsEb3H4lEJlit9XULLgflkJwTbeSR/UwXTqrEca
	 apkvphIPE8+BYqFn9/GZmtR9PT8ttXGYePHX22AKChUlM4bY7ZGXsi/9Win7KhS4zu
	 iA0H0tOC1/wK/MMHLj55UBdnvDVYLe5/4wOwVSGPNcLunw/I5QN2r9kLhRcU6Ajwll
	 mnw6v4YC3s7UA==
Message-ID: <sashiko-outbox-282176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] scsi: Revert "scsi: target: iscsi: Fix
 hang for aborted WRITE_PENDING commands"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261221171316.1184659-121-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-121-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 17:42:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: target: iscsi: standalone revert hangs
  target_put_cmd_and_wait()
--

commit edfc75ae91297ba261546e930fc80b1655da3402
Author: Dmitry Bogdanov <d.bogdanov@yadro.com>

scsi: Revert "scsi: target: iscsi: Fix hang for aborted WRITE_PENDING comma=
nds"

This commit removes the target_complete_cmd() call from the aborted
solicited Data-Out path in __iscsit_check_dataout_hdr(), reverting commit
d5869dae5080 ("scsi: target: iscsi: Fix hang for aborted WRITE_PENDING
commands").

Link: https://patch.msgid.link/20261027180123.13163-2-d.bogdanov@yadro.com

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index 124ff269b8e75..62ada3a52210e 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c
> @@ -1533,10 +1533,8 @@ __iscsit_check_dataout_hdr(struct iscsit_conn *con=
n, void *buf,
>  		 */
>  		if (se_cmd->transport_state & CMD_T_ABORTED) {
>  			if (hdr->flags & ISCSI_FLAG_CMD_FINAL &&
> -			    --cmd->outstanding_r2ts < 1) {
> +			    --cmd->outstanding_r2ts < 1)
>  				iscsit_stop_dataout_timer(cmd);
> -				target_complete_cmd(se_cmd, SAM_STAT_TASK_ABORTED);
> -			}
> =20
>  			return iscsit_dump_data_payload(conn, payload_length, 1);
>  		}

[Severity: High]
Does backporting this revert without its companion upstream fix leave
aborted write commands stuck in target_put_cmd_and_wait()?

When a LUN reset aborts a solicited write in TRANSPORT_WRITE_PENDING state,
core_tmr_lun_reset() holds dev->lun_reset_mutex and blocks in
core_tmr_drain_state_list() -> target_put_cmd_and_wait() until
se_cmd->cmd_kref drops to zero.

When the initiator sends the final Data-Out PDU, __iscsit_check_dataout_hdr=
()
stops cmd->dataout_timer, dumps the payload, and returns without setting
*success.  Because *success stays false, iscsit_handle_data_out() returns
early without calling target_execute_cmd().

With target_complete_cmd() removed and cmd->dataout_timer stopped so timeout
recovery cannot close the connection, se_cmd->cmd_kref is never released
while the connection remains open.  The reset worker hangs indefinitely whi=
le
holding dev->lun_reset_mutex, blocking subsequent LUN resets on the device.

Backport the companion patch from the same upstream series (removing the
CMD_T_ABORTED early returns in __iscsit_check_dataout_hdr() and
iscsit_execute_cmd()) together with this revert.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-121-sashal@kernel.org?part=3D1
