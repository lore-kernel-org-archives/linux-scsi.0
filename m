Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364398;
	b=RMb984zFHjcJNLuU66sX+7KQoikg4gCbdtaei/WlmraV972jdxkA4iAoLv1RHM71oML3
	 FCp6VU1GzQOONFPmXZ+vqOaaYShmu+hsBugy0mtJ/R3hPK55ehLRzPd/MUsL/TSY7I7wD
	 nboaNrGyAmL25Z+ci3T/CSE5Qc33IGP08nfXAeZR28uOvjNCuK8Nne7ZGyXg+jTuTZJBF
	 1GMaLkYfDRAavSoW6/87mbTO3K/z6eBceyXD92YhlGfeEpvwIvl7pMAfM3WOtX0SFmax3
	 UCxr6qooDdfGmSxvQzreGoF8Q/B2L1ej3q30nW6G+F583mYcz34oEMOzSOKXJYd83gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364398;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uy/1lcVQpL4NF+sulaoF3Ril9dH3/0ROqsKyge8ZtI0=;
	b=dW9M5BVfYS8s3UgBxzCi4jbsjURkOchyTQkkTilDgEmcebEVe7nbyTm6ByJa4A1AqTHU
	 io/CrYJ1Du1h8JxSfGQxJsYt7nhHEjvrh4o5I/vvy7qOZoyidpXbeq9lC421KVYcm5DYU
	 rOtTC3PAnnWeR7W+j8Pr3Irq8CBfXBcC/dgL/wIv1wOjf34nx3kiIL7gvyT+ugIFzLD+G
	 GxX1hpMutPcep/yfMiVkniFOzQ84BSpMcB8tvjqr7vMO02wNuQPzkZSuRAPgCWWPYtLqc
	 J1a4kDXrRAUSbEVYmil5RWl58d0taRIO6dG/frond0pieGKK2rdFV+1/tPGxKDefYKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xq8i96eb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B1B606A684;
	Fri,  4 Dec 2026 06:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xq8i96eb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3988D1F00A10;
	Fri,  4 Dec 2026 06:06:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364398;
	bh=uy/1lcVQpL4NF+sulaoF3Ril9dH3/0ROqsKyge8ZtI0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xq8i96ebYix9O+Na1ycA4nUTZ+dnzTmr51+Dd/arEOWf7uyimF0I+wGkO+460cmFX
	 y8muigEiuFoSUxwYZ3yFfzN064RoSZZBc2KWMYtgwQDJDzvVfZaBi/pBLSYcBMj/qv
	 AMeZW9rR8XhXFBW6H0D1uo7VyZIWGB/f13rEuFcVXQzeRFv6o+tX0fBf5XRq6QsJA7
	 G6H3QAezaA8OPXONUZ1j1+89VPYknxi6ZZkwhpz6S6bTT4OMkjpPaPOzmpvJsFke3U
	 TILCjYH7kukGKd9S7EkgSramUpifZJDGXcJ2fNg3+K2pb7unTIA50AXUee3mVbOFWq
	 1tYpzZ08N29hg==
Message-ID: <sashiko-outbox-249183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 scsi-fixes 2/3] scsi: target: iscsi: Check Data and
 R2T SNACK ranges without wrap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261204054748.45560-3-bugs@stellman-greene.com>
References: <20261204054748.45560-1-bugs@stellman-greene.com>
 <20261204054748.45560-3-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:06:37 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] scsi: target: iscsi: uninitialized ITT 0 collision in
  iscsit_add_reject_common()
- [Medium] scsi: target: iscsi: ignored -ENOMEM leaks Reject cmd in
  iscsit_add_reject_common()
--

commit f16fa2dff107b9597ae68bb5108303bdbef252b0
Author: Andrew Stellman <astellman@stellman-greene.com>

scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap

This commit widens the BegRun + RunLength range checks in
iscsit_handle_r2t_snack() and iscsit_handle_recovery_datain() to u64 so that
wrapping sums are rejected as Bookmark Invalid instead of bypassing the che=
ck.

> diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/is=
csi/iscsi_target_erl1.c
> index 312e0502b9f0e..3562e9ad5e4c8 100644
> --- a/drivers/target/iscsi/iscsi_target_erl1.c
> +++ b/drivers/target/iscsi/iscsi_target_erl1.c
> @@ -134,7 +134,7 @@ static int iscsit_handle_r2t_snack(
>  	}
> =20
>  	if (runlength) {
> -		if ((begrun + runlength) > cmd->r2t_sn) {
> +		if ((u64)begrun + runlength > cmd->r2t_sn) {
>  			pr_err("Command ITT: 0x%08x received R2T SNACK"
>  			" with BegRun: 0x%08x, RunLength: 0x%08x, exceeds"
>  			" current R2TSN: 0x%08x, protocol error.\n",

[Severity: Critical]
Can this Reject path (and the matching check in
iscsit_handle_recovery_datain()) leave an uninitialized init_task_tag of 0 =
on
conn->conn_cmd_list and corrupt the list when a later PDU uses ITT 0?

Both range checks call iscsit_add_reject_keep_conn() ->
iscsit_add_reject_common(..., true) from commit "scsi: target: iscsi: Don't
drop live command refs on SNACK Reject".  iscsit_allocate_cmd() zeroes cmd,
and iscsit_add_reject_common() never sets cmd->init_task_tag =3D RESERVED_I=
TT.

Until the initiator advances ExpStatSN past the Reject's StatSN,
iscsit_find_cmd_from_itt() matches the Reject cmd for any PDU with ITT 0.  =
An
ISCSI_OP_TEXT PDU with ITT 0 and TTT !=3D 0xffffffff then double-adds
cmd->i_conn_node in iscsit_process_text_cmd(), corrupting conn->conn_cmd_li=
st.

The same path also overwrites cmd->buf_ptr in
iscsit_build_sendtargets_response() without freeing the Reject header, raci=
ng
with iscsit_send_reject().  Setting cmd->init_task_tag =3D RESERVED_ITT in
iscsit_add_reject_common() avoids ITT 0 collisions.

[Severity: Medium]
Does iscsit_add_reject_common() leak the Reject iscsit_cmd, its sess_tag_po=
ol
tag, and cmd->buf_ptr when iscsit_add_cmd_to_response_queue() returns -ENOM=
EM?

iscsit_add_reject_common() ignores the return value of
iscsit_add_cmd_to_response_queue(), which allocates a struct iscsi_queue_req
with GFP_ATOMIC and can fail with -ENOMEM.  When keep_conn is true, it still
returns 0 and leaves cmd linked on conn->conn_cmd_list in ISTATE_SEND_REJEC=
T.

Because cmd is never queued to the TX thread, it never reaches
ISTATE_SENT_STATUS, so iscsit_ack_from_expstatsn() cannot reclaim it until
the connection closes.  Unlinking cmd, calling iscsit_free_cmd(cmd, false),
and returning -1 on error avoids stranding it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204054748.4556=
0-1-bugs@stellman-greene.com?part=3D2
