Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182276;
	b=WFv6GBWswKVGyFgOLpm5UEO1BpEKkBb7XQbE4KLfKmlTK8PGziz0K4CANEb7by5Yytbh
	 Rl1LMrrUIjQRKFCh4JeK9ViEinRIdmRysBWsYheWCc8K6+sGANGRVV5t9RFmCTTXPeA9N
	 VNStdjOTW61SLzsDiJ5J4tatnWClV1YpfAHB+9Lm/Qg8IZ/yLiASPKUtfxyv1nZXHFtFk
	 WeX9mjM2OmdTjP8CTZ8Pqbl9zcq7glwpUxHgFOnbsbC0GCPAV1m8I3VxevNCTZa2A2Ay6
	 tEqQHz86weYt1ut1GLpGm74VlicYjLYYAh4aPxjPqsAHvOiF6A8fgSONrB8JRwLw85A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Qps2kxslK4x2brgeiLM9Uu87DgdggaxH41ct8awxtGg=;
	b=vF0BknH61esI8+e5hOsYM7QutlYRQ1xD5xwmokWbz7x5dMAdo20E6vi7lPyBBKNVEQCi
	 sPv4hnhc8CBFnwDAUXc6kEMI003CZKq2/V+MkLU0IfZkNdq+3snpIwW4N+5H2Qk2pI7CS
	 jF54I6PFWkcgKj4AX5Kvy/6cXI3AuKWW6pnGK71RCsxGuD3aoQnEbOPdRNcM4tH2l+0Rk
	 aMENYRgo7y2pphfKN9KJ3QyApZsm906uxpkH/nd8YInwEgbdnoZJR9oeRSTbHGjL5b1x1
	 N03TdHzemBLMaf6X+bLRRLZx/4K/Xtl6J7G8z+h6bTYyOYUYC6VppZUZNT6XRmnSb6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ksi7mXF9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22674606A6B4;
	Sun, 13 Dec 2026 17:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ksi7mXF9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E271F01562;
	Sun, 13 Dec 2026 17:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182275;
	bh=Qps2kxslK4x2brgeiLM9Uu87DgdggaxH41ct8awxtGg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ksi7mXF9MwVUpv9IeWB5RAxlhXMF2k+S4i0CD7O3/0hdRmiis6YjUEhJ2l56BOGzh
	 DBhRwtNMtLkATjKHPkK24E40BOW+Zwy7HnQSdc7DJT0mQKA1v8ntepyyPrtGTWYFeM
	 wFofAXwqRcGO5hMDgBJn2y8sCUbszQdUZVDGNbmtnmokMME8DlC5lUfaIc4gJtLKF0
	 AXiSErsRZCQ1YWeSxu6dTLFlPTfa2jVKjY9IoeB8pjUXCpj6J1I7EuR5cKRy98SkII
	 xgXZ18KwoniNWBeGoMjp/8sHeny4gwo797A65MiQIxMVUhHqXqoFsi34ecgwqB+n0b
	 evjrkKHGUC6sA==
Message-ID: <sashiko-outbox-267052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] target/iscsi: reject transfers that overflow list
 offsets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261213170426.632154-1-shawnq1@163.com>
References: <20261213170426.632154-1-shawnq1@163.com>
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
Date: Sun, 13 Dec 2026 17:17:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] target/iscsi: unread ImmediateData desynchronizes TCP stream
  on -E2BIG reject
- [Low] target/iscsi: Fixes trailer cites b094a4bd840e instead of
  e48354ce078c
- [Low] target/iscsi: rejects valid near-4 GiB transfers instead of
  fixing u32 wrap
--

commit 42f7a82ca290e79c7971b5a5add986f7cd3dcc3c
Author: Shawn Shao <shawnq1@163.com>

> target/iscsi: reject transfers that overflow list offsets
>
> When either DataSequenceInOrder or DataPDUInOrder is negotiated as No, the
> LIO target builds sequence or PDU lists using u32 byte offsets. A valid
> READ(16) near the 4 GiB byte limit can wrap offset + mdsl in the list-cou=
nt
> loop. The loop then fails to reach the transfer length and keeps the
> command-processing thread busy indefinitely.
>
> Reject a transfer before list counting or allocation when its length leav=
es
> no room for one negotiated data segment in the u32 offset space. The exis=
ting
> caller turns the error into an iSCSI resource Reject.
>
> Fixes: b094a4bd840e ("iscsi-target: Change iscsi_target_seq_pdu_list.c to=
 honor MaxXmitDataSegmentLength")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
Should the Fixes tag cite commit e48354ce078c ("iscsi-target: Add iSCSI
fabric support for target v4.1") instead?

Commit b094a4bd840e ("iscsi-target: Change iscsi_target_seq_pdu_list.c to
honor MaxXmitDataSegmentLength") only factored out mdsl for DMA_TO_DEVICE;
the wrapping u32 offset additions in iscsit_determine_counts_for_list()
were present since the original import.

> diff --git a/drivers/target/iscsi/iscsi_target_seq_pdu_list.c b/drivers/t=
arget/iscsi/iscsi_target_seq_pdu_list.c
> index dcae93e5c5ac7..c866893548362 100644
> --- a/drivers/target/iscsi/iscsi_target_seq_pdu_list.c
> +++ b/drivers/target/iscsi/iscsi_target_seq_pdu_list.c

[ ... ]

> @@ -202,7 +203,8 @@ static void iscsit_determine_counts_for_list(
>  	struct iscsit_cmd *cmd,
>  	struct iscsi_build_list *bl,
>  	u32 *seq_count,
> -	u32 *pdu_count)
> +	u32 *pdu_count,
> +	bool *length_overflow)
>  {
>  	int check_immediate =3D 0;
>  	u32 burstlength =3D 0, offset =3D 0;
> @@ -215,6 +217,10 @@ static void iscsit_determine_counts_for_list(
>  	else
>  		mdsl =3D cmd->conn->conn_ops->MaxRecvDataSegmentLength;
> =20
> +	*length_overflow =3D cmd->se_cmd.data_length > U32_MAX - mdsl;
> +	if (*length_overflow)
> +		return;

[Severity: Low]
Does this need to reject valid transfers in (U32_MAX - mdsl, U32_MAX]
instead of fixing the wrapping comparisons directly?

When mdsl is negotiated to 16777215, this rejects a ~16 MiB window of
valid RFC 3720 transfer lengths and adds a length_overflow out-parameter.

Rewriting (offset + mdsl) >=3D cmd->se_cmd.data_length as
(cmd->se_cmd.data_length - offset) <=3D mdsl in
iscsit_determine_counts_for_list(), iscsit_do_build_pdu_and_seq_lists(),
and iscsit_set_datain_values_no_and_yes() avoids the wrap.

The in-order path in iscsit_set_datain_values_yes_and_yes() already
handles transfers up to U32_MAX this way.

[ ... ]

> @@ -532,7 +539,10 @@ int iscsit_build_pdu_and_seq_lists(
>  			bl.type =3D PDULIST_IMMEDIATE_AND_UNSOLICITED;
>  	}
> =20
> -	iscsit_determine_counts_for_list(cmd, &bl, &seq_count, &pdu_count);
> +	iscsit_determine_counts_for_list(cmd, &bl, &seq_count, &pdu_count,
> +					 &length_overflow);
> +	if (length_overflow)
> +		return -E2BIG;

[Severity: Medium]
Can returning -E2BIG here desynchronize the TCP stream when a large WRITE
carries ImmediateData?

iscsit_get_rx_pdu() reads only the PDU header before calling
iscsi_target_rx_opcode() -> iscsit_handle_scsi_cmd() ->
iscsit_setup_scsi_cmd().  On -E2BIG, iscsit_setup_scsi_cmd() calls
iscsit_add_reject_cmd() and returns -1 without draining ImmediateData:

drivers/target/iscsi/iscsi_target.c:iscsit_handle_scsi_cmd() {
	...
	rc =3D iscsit_setup_scsi_cmd(conn, cmd, buf);
	if (rc < 0)
		return 0;
}

Because iscsit_handle_scsi_cmd() returns 0 without calling
iscsit_dump_data_payload(), iscsit_get_rx_pdu() stays in the receive loop
and reads the unread ImmediateData bytes as the next iSCSI PDU header,
either parsing write data as iSCSI opcodes or dropping the connection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213170426.6321=
54-1-shawnq1@163.com?part=3D1
