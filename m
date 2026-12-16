Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379510;
	b=Sp49xLTD2YVLH+adL17/2ZznPt0tWNQqHYPJZAXKoCIxTsoKJHaMHYznD3LwL6shPeB/
	 6KMl22gH8eQsRZYHtvZmvG957D+aEKyW9e6RotIMOAFQac9FFUsG9M1VokJlcX4FouQeZ
	 GuZWx22ALg0MUn2XCx7w29XlzlQX2/+VXrWhfwR8CCeJJNWLwqTOZt3V/RZFNiAs8oXnl
	 pX+OW+oe1CMhx33EirWRUK3mUHm+2mTEInjeORepKnwUpsXqojEp6CYeICc94YedhBrq3
	 NsbyweeFEJCVBgTzNaIoxZM4FwfwEEdtDSRylUigqavCV/K3n9Rs396/hWwF0DfovzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zCFqfBQI3QND4goIS5vD4P021KD7STFZam6JGn9pan4=;
	b=RBS56qgIihEPGPrfe8/+K9SO6anKyf6gnJgmOPrIl1Rxa9+OFUqXHfHEpxfbOmKz34ge
	 rJlF73qK/VQWf8e4WtX5ZD0KC1dSi5hXFgs7Byt+VzXp+YubS2h5C/qy+Ijv4nGSqRn8Z
	 aYWQ3DWaGHr7Lo4PGUOM1KPaCT8bkME0/SKQsWrpq5AfV1DEFzLSx8SDKxdC5InIEhH+w
	 viErCLhlA/ytfpz2gQoW2vYyJ17de9IMy05BSku8XMu2UmQNizrnQeOlS4MR0wkJ/sEPO
	 mWqDw0uHkxiyLm9sZatqItlKj8/KEYtIPKbgcbE/up23KGUEjhdz5zvIHOMd++75Rug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcrVASk5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F95606A31D;
	Wed, 16 Dec 2026 00:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcrVASk5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8CC1F01562;
	Wed, 16 Dec 2026 00:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379510;
	bh=zCFqfBQI3QND4goIS5vD4P021KD7STFZam6JGn9pan4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dcrVASk57ByxTp+WKQuEAqHcAIG3N5XP9M4kipd5TKvSDZPb8GmpzQEP48qRnVigV
	 z2vExnVcEuSDN3QCjGW17r2tODxIdOMCDtT0RM8m94fjf9Ery7kcJ8hIM2Rygr1hyV
	 EkXuh7DqfddpjkNYSt0skJ+fIMUKU1m0Cagr5u/xQHuCdtRctD7Qw7iLSR4yQ2EA0X
	 R7n8IxWbf9QPvDJpwPqhSo7+O6es99UP8aNsBhhbPgccfcfHjdI0NmceyEX9fWjR/P
	 6w2x97fqOLn/QV/HzqaRvCIqWTFfTJmjrWEOk3WM7j8ierhyCpbV8BQKag+7FD/NRT
	 H9vgsC03KWteQ==
Message-ID: <sashiko-outbox-271663@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: target: core: Check the I_T nexus registration
 for non-holders
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ciro Iriarte" <ciro.iriarte+software@gmail.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com>
References: <2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com>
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
Date: Wed, 16 Dec 2026 00:05:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: target: hot-path I/O regression in
  core_scsi3_pr_seq_non_holder()
- [Low] scsi: target: dead write-only DEF_PR_REG_ACTIVE and RCU lookup
  on teardown
--

commit 2831ec735ce7616e7115a78fe71724a4d259402b
Author: Ciro Iriarte <ciro.iriarte+software@gmail.com>

scsi: target: core: Check the I_T nexus registration for non-holders

This commit changes core_scsi3_pr_seq_non_holder() to look up the
per-session persistent reservation registration via
core_scsi3_locate_pr_reg() for all non-holder commands instead of checking
DEF_PR_REG_ACTIVE on se_dev_entry, and removes the isid_mismatch parameter.

> diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core=
_pr.c
> index 7b0a328766109..376ed8cd4faee 100644
> --- a/drivers/target/target_core_pr.c
> +++ b/drivers/target/target_core_pr.c

[ ... ]

> @@ -349,28 +349,15 @@ static int core_scsi3_pr_seq_non_holder(struct se_c=
md *cmd, u32 pr_reg_type,
>  	int legacy =3D 0; /* Act like a legacy device and return
>  			 * RESERVATION CONFLICT on some CDBs */
> =20
> -	if (isid_mismatch) {
> -		struct t10_pr_registration *pr_reg;
> -
> -		/*
> -		 * Another I_T nexus of the holder's initiator.  DEF_PR_REG_ACTIVE
> -		 * is shared by all of its sessions, so look for a registration
> -		 * made through this one.
> -		 */
> -		pr_reg =3D core_scsi3_locate_pr_reg(cmd->se_dev, nacl, se_sess);
> -		if (pr_reg) {
> -			registered_nexus =3D 1;
> -			core_scsi3_put_pr_reg(pr_reg);
> -		}
> -	} else {
> -		struct se_dev_entry *se_deve;
> -
> -		rcu_read_lock();
> -		se_deve =3D target_nacl_find_deve(nacl, cmd->orig_fe_lun);
> -		if (se_deve)
> -			registered_nexus =3D test_bit(DEF_PR_REG_ACTIVE,
> -						    &se_deve->deve_flags);
> -		rcu_read_unlock();
> +	/*
> +	 * DEF_PR_REG_ACTIVE is kept per se_dev_entry, which all sessions of
> +	 * an initiator share, so it cannot tell whether this I_T nexus is
> +	 * registered.  Look for a registration made through this session.
> +	 */

[Severity: Low]
Does removing this test_bit(DEF_PR_REG_ACTIVE, &se_deve->deve_flags) leave
DEF_PR_REG_ACTIVE and se_dev_entry.deve_flags completely write-only?

core_scsi3_pr_seq_non_holder() was the only reader of DEF_PR_REG_ACTIVE in
the tree.  __core_scsi3_add_registration(),
core_disable_device_list_for_node(), and __core_scsi3_free_registration()
still update it, including an RCU lookup on teardown just to clear the bit.

The new comment also refers to DEF_PR_REG_ACTIVE as live state.  Unless this
cleanup is deferred to a follow-up patch to keep stable backports minimal,
DEF_PR_REG_ACTIVE, deve_flags, and its remaining write-only sites can be
removed.

> +	pr_reg =3D core_scsi3_locate_pr_reg(cmd->se_dev, nacl, se_sess);
> +	if (pr_reg) {
> +		registered_nexus =3D 1;
> +		core_scsi3_put_pr_reg(pr_reg);
>  	}

[Severity: Medium]
Can calling core_scsi3_locate_pr_reg() unconditionally here regress I/O
throughput and tail latency on multi-initiator LUNs?

Every SCSI command reaches core_scsi3_pr_seq_non_holder() via
__target_execute_cmd() -> target_check_reservation() under the per-device
dev->dev_reservation_lock.  Under Registrants Only, All Registrants, or
Write Exclusive reservations, every non-holder hits this on READ and WRITE.

Previously this did an RCU lookup and test_bit().  Now, inside
dev->dev_reservation_lock, it formats the iSCSI ISID with snprintf() in
lio_sess_get_initiator_sid(), takes nested dev->t10_pr.registration_lock,
and linearly scans registration_list with strcmp(), stalling all LUN I/O.

It also runs atomic_inc_mb() and atomic_dec_mb() on pr_reg->pr_res_holders
without dereferencing pr_reg, dirtying the cacheline shared with
pr_reg_nacl and pr_reg_list across CPUs, and runs even for CDBs that ignore
registered_nexus such as TEST_UNIT_READY and INQUIRY.

A boolean helper that compares the precomputed binary pr_reg_bin_isid and
sess_bin_isid without snprintf(), strcmp(), or bumping pr_res_holders (and
only when registered_nexus is needed) would avoid this hot-path overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/2d7f0a3b-b11b-4787-=
aea3-b4aabdc0f495@gmail.com?part=3D1
