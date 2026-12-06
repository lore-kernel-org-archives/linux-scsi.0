Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575984;
	b=4B9QqqFVPVPz0S7+YQ5lSjWSb9FE69tDtg307AMZqamaAIqUhvqe/8Zcrfl8mLggxbne
	 vjmKNmp4Dk4cGSgz/ii9oFpYy75I9MMdTLiLGjiYBgsRmDYMlTYBoZF+S1h3/MtzTcxN4
	 jeNzZRzGBtJgiYPgKFfZVaS8/eg5uJ3RBu/8jjgjVaG7beCsEOKu6ba1iaw4UKRvZezt6
	 HxmuP2Qm2l6Z9ny3u+WnMtMIFkWngF9YEeVfyEqIFO8YTRq/XEee9la9rD3UJzIRBMkNe
	 6tPjg/EGpoK427T7mRGpwCRFwRbo7TAp4xukjn3xRdVRwsnn0OyXPiC9zIJxeR4F24g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575984;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4k/ZatX8H30yCo+OTjpvgsTZxHD1hwEToUI2+jufr9c=;
	b=Hsi7zzoKXy2ziwJQ0S/Yvfnl7tYeRgAwsOOz+EP5AOeES5UTvG17eVZ15jn7uRTM/Gki
	 U1dt8UhHs71GGxXDAYNhpMdLKDnlWvDLZewYl89oBzID5mTc4HUgBlnfzf6RWL/SR95g6
	 RWw8RHnUtObdc/UhMKjxiZ+8WQFW15KAB59pfZGlHVfIjSPvii5CwRjqDaAnfzNHdLil4
	 QMv16L3u0CzVpIG7B2h7Ejjzn/fCbn5Q84QTB6r5DJzcVzFpXKZd5tuB+i92Jlty3ysgE
	 FjW1x2GhTj8nejWoxxNRFTCizViJox1QZ+6EuDa2bWr3Ps5O544MBW8G26pguDR3r+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRF+KmDY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC37606A32F;
	Sun,  6 Dec 2026 16:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRF+KmDY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B20591F0092B;
	Sun,  6 Dec 2026 16:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575983;
	bh=4k/ZatX8H30yCo+OTjpvgsTZxHD1hwEToUI2+jufr9c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LRF+KmDYG1bCtYz85SSRBfB/QtV2ecP4hojoY37vftvF/ZpvYRcF7eI/YBEqJOTlZ
	 bBi20RUeSlMXnjMcu2lyQENZciql6kfkXK8Q5wDGzLHy19J+wH8/6mSeahkr1QMe2n
	 8rO+AItjFQU2obTD8KQyG7egzBehZEC70aIy7CTzlwsKbWQzRGk2b3RFsDeVhO8TY+
	 9dMBjRN4xTqwXAIXz1Ka1JTE8ietNQBXqyTgjlF5bk42lFTl8GSYvNnc+lvn5lKziS
	 mKdet6I6obZzY78pWFm+OVhnBK3isNIwY4jr72ax9vJ/ceqF5aWE0CqDo/cf5lAFza
	 8UmqGNXe2H4NA==
Message-ID: <sashiko-outbox-252570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 scsi-fixes 3/3] scsi: target: iscsi: Bound Status
 SNACKs to unacknowledged StatSNs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261206163240.88044-4-bugs@stellman-greene.com>
References: <20261206163240.88044-1-bugs@stellman-greene.com>
 <20261206163240.88044-4-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:53:03 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] scsi: target: iscsi: premature break and stat_sn race in
  status SNACK
- [Medium] scsi: target: iscsi: status SNACK drops in-flight status
  before state update
- [Low] scsi: target: iscsi: missing WRITE_ONCE() on TX conn->stat_sn
  increments
--

commit 430f07a801e6f36f9f15f527a89a523e46220146
Author: Andrew Stellman <astellman@stellman-greene.com>

scsi: target: iscsi: Bound Status SNACKs to unacknowledged StatSNs

This commit initializes conn->exp_statsn at login completion, ignores
out-of-window ExpStatSN updates, bounds Status SNACK ranges to sent
unacknowledged StatSNs, and checks cmd->i_state under conn->cmd_lock
before queueing status recovery.

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index 2b4956f46c132..5e46c6e2dc2dd 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c
> @@ -951,6 +951,9 @@ static void iscsit_ack_from_expstatsn(struct iscsit_c=
onn *conn, u32 exp_statsn)
>  	LIST_HEAD(ack_list);
>  	struct iscsit_cmd *cmd, *cmd_p;
> =20
> +	if (iscsi_sna_lt(exp_statsn, conn->exp_statsn) ||
> +	    iscsi_sna_gt(exp_statsn, READ_ONCE(conn->stat_sn)))
> +		return;
>  	conn->exp_statsn =3D exp_statsn;
> =20
>  	if (conn->sess->sess_ops->RDMAExtensions)

[Severity: Low]
Should the concurrent TX-path increments of conn->stat_sn use WRITE_ONCE()
to match this READ_ONCE() and the one in iscsit_handle_status_snack()?

TX-path builders such as iscsit_build_rsp_pdu() and cxgbit_tx_datain_iso()
update conn->stat_sn with plain conn->stat_sn++ without a shared lock,
leaving a KCSAN data race against the lockless RX-path reads.

[ ... ]

> diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/is=
csi/iscsi_target_erl1.c
> index 5d59f409b2256..d8b91db0eef31 100644
> --- a/drivers/target/iscsi/iscsi_target_erl1.c
> +++ b/drivers/target/iscsi/iscsi_target_erl1.c

[ ... ]

> @@ -510,20 +514,22 @@ int iscsit_handle_status_snack(
>  			continue;
>  		}
> =20
> -		spin_lock_bh(&cmd->istate_lock);
> -		if (cmd->i_state =3D=3D ISTATE_SEND_DATAIN) {
> -			spin_unlock_bh(&cmd->istate_lock);
> -			pr_err("Ignoring Status SNACK for BegRun:"
> -				" 0x%08x, RunLength: 0x%08x, assuming this was"
> -				" a protactic SNACK for an untransmitted"
> -				" StatSN\n", begrun, runlength);
> +		spin_lock(&cmd->istate_lock);
> +		if (cmd->i_state !=3D ISTATE_SENT_STATUS) {
> +			spin_unlock(&cmd->istate_lock);
> +			spin_unlock_bh(&conn->cmd_lock);
>  			begrun++;
>  			continue;
>  		}

[Severity: Medium]
Can the list_for_each_entry() loop above break on the wrong command and
silently drop a valid Status SNACK?

iscsit_allocate_cmd() zeroes cmd->stat_sn for every new command on
conn->conn_cmd_list.  If an older in-flight command sits ahead of a
completed command at StatSN 0, the loop breaks early and this check
skips begrun without scanning the rest of the list, stalling recovery.

The loop also reads cmd->stat_sn without cmd->istate_lock while the TX
thread writes it in iscsit_build_rsp_pdu().  Locking cmd->istate_lock
inside the loop and matching both i_state =3D=3D ISTATE_SENT_STATUS and
stat_sn =3D=3D begrun (as iscsit_ack_from_expstatsn() does) fixes both.

[Severity: Medium]
Can this check silently drop a valid Status SNACK if it arrives after a
status PDU is transmitted on the wire but before iscsit_response_queue()
updates cmd->i_state?

TX thread                           RX thread
iscsit_response_queue()
  iscsit_send_response()
    iscsit_build_rsp_pdu()
      cmd->stat_sn =3D conn->stat_sn++
    iscsit_xmit_pdu()
                                    iscsit_handle_status_snack()
                                      READ_ONCE(conn->stat_sn)
                                      cmd->i_state !=3D ISTATE_SENT_STATUS
                                      begrun++; continue;  <-- dropped
  cmd->i_state =3D ISTATE_SENT_STATUS

Because conn->stat_sn advances before transmission while cmd->i_state is
still ISTATE_SEND_STATUS, a Status SNACK for a digest error on that PDU
passes the range check and is silently skipped here, stalling ERL>=3D1
recovery until timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206163240.8804=
4-1-bugs@stellman-greene.com?part=3D3
