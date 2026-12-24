Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077203;
	b=n7ClYncxsdmOJq6ulOnKhCxm/Bwd2ZhZs7hgscaIuc+eti5opeHpj4TSIsaqR7bgeRJO
	 SWwlneyR5HwU+eJLJGnE+qToMhc9JufiSM3dGK978X3/RevrzHo4ouwQ5pUnxv4InflOJ
	 fAvl6HFMywyMgTi2QLA1zZFfMxEl3BuVi9oD25g6F+sscgHkGIoFxK2ULecf2OMkxPlWO
	 mUPvM8H8hh8Mqbv2HrEhVTyu6SPqSJXZtCbMSKJEOn5XQRTcB5t+fR59B+IEYwQmZWyBZ
	 /chvv3OVAli9QmA8BWPFxOUBBQ2fZni3SrOUom76yC3Tr4mEjFWxzP9pRWdq3hxtqFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CIta0LXe/QCXlUbSknVad79l9im0I9TkRSLAfG+pIKs=;
	b=4pLzxog3wZm7KltguDSNnkbI+0Dp9E9IyZpI7eLlL/nq30Mb2IEL6E7SIapo/yybqsCt
	 ttvo27A6jHzdDGwXLEWK6F8EoY00OfAIFAyvAngEZ0jg1K6rHKawwq2N+gvvZwMAXByT+
	 CltQOxnOez7FvKMtWErOQtybtK5UaznV9ztvftGhql4P+oibHsprIF/qnzUuGr0fVoBZd
	 s/7RPw63oAPHsnpxj8V4Q5WPThdKLQ1FS7KgMC8O5uJaExAwJmgaPHr1BrEobsxuTmuON
	 BxgeKEwPrPZEC6H2enfsDuUkSzNEfto3amijY9wV+jDpj+mLUF2/8xTPC59tpeejIDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnXQStV5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA34606A31A;
	Thu, 24 Dec 2026 01:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnXQStV5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D921B1F000D9;
	Thu, 24 Dec 2026 01:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798077203;
	bh=CIta0LXe/QCXlUbSknVad79l9im0I9TkRSLAfG+pIKs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gnXQStV5GcBgLgqL5d30gyrchHxCze1GWgUcX1zeSB5oXckMPwTxa3QHtzkMHq5Uf
	 zdZUGo4tbyBre5ujWfmzwehorNdZFMcLiuJtWqDHIH8nAx3Qmw9QcrJ+I0l4KBtLyR
	 DHcERNV6VXtmPXI8sRzcRlJRDMwnJEoFG2RYVtV3xqVec4OBCEU4yQ3UjqQvEhRIgn
	 9BD8PH/Ra+JHkV3hgKF4zA9L7oSZqpbuPMpoW8TRSoI1ZG29bcyca0dIR28Sy90R4D
	 /udN5yPZL6qV7YKeHUY4i5x9Oe+h5f7ek6Mz9u/Rk3KfTaGonKNsTRS19UR34KZ0aQ
	 SWaVYUHgr3aow==
Message-ID: <sashiko-outbox-286743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] scsi: target: iscsi: don't attach a connection
 to a closing session
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Wade" <danjwade95@gmail.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <4c00176f95a97fba239bb344e2acfbaca0736423.1798073391.git.danjwade95@gmail.com>
References: <cover.1798073391.git.danjwade95@gmail.com>
 <4c00176f95a97fba239bb344e2acfbaca0736423.1798073391.git.danjwade95@gmail.com>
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
Date: Thu, 24 Dec 2026 01:53:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: target: iscsi: kthread UAF on iSER after
  iscsit_stop_kthreads()
--

commit f2f3a617bd10eb4d227d46583444d16bbe07192b
Author: Daniel Wade <danjwade95@gmail.com>

scsi: target: iscsi: don't attach a connection to a closing session

This commit rechecks whether a non-zero TSIH session is closing under
sess->conn_lock in iscsi_post_login_handler(), and stops the connection
kthreads and aborts the login if so.  It also defers moving the
connection to TARG_CONN_STATE_LOGGED_IN, applying session parameters,
and counting the login as accepted until after that check.

> diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target/i=
scsi/iscsi_target_login.c
> index 52cb29d30eca2..b63feb84d766f 100644
> --- a/drivers/target/iscsi/iscsi_target_login.c
> +++ b/drivers/target/iscsi/iscsi_target_login.c
> @@ -674,23 +674,31 @@ void iscsi_post_login_handler(

[ ... ]

>  	if (!zero_tsih) {
> -		iscsi_set_session_parameters(sess->sess_ops,
> -				conn->param_list, 0);
> -		iscsi_release_param_list(conn->param_list);
> -		conn->param_list =3D NULL;
> -
>  		spin_lock_bh(&sess->conn_lock);
> +		/*
> +		 * The session may have started closing during the negotiation.
> +		 * iscsit_close_connection() decides that under conn_lock.
> +		 */
> +		if (atomic_read(&sess->session_fall_back_to_erl0) ||
> +		    atomic_read(&sess->session_logout) ||
> +		    atomic_read(&sess->session_close)) {
> +			spin_unlock_bh(&sess->conn_lock);
> +			pr_err("iSCSI session is closing, failing login on CID: %u\n",
> +			       conn->cid);
> +			/*
> +			 * Still in TARG_CONN_STATE_IN_LOGIN, so the kthreads
> +			 * leave the cleanup to us.
> +			 */
> +			iscsit_stop_kthreads(conn);
> +			iscsit_dec_conn_usage_count(conn);
> +			iscsi_target_login_sess_out(conn, zero_tsih, true);
> +			return;
> +		}

[Severity: High]
Can calling iscsit_stop_kthreads() here trigger a use-after-free of
conn->tx_thread and conn->rx_thread on iSER?

iscsit_stop_kthreads() stops both kthreads with kthread_stop(), freeing
their task_structs without clearing rx_thread_active or tx_thread_active
under conn->state_lock.

On iSER, isert_conn->state stays ISER_CONN_BOUND through login
completion.  The prior iscsit_stop_kthreads() error path was unreachable
on iSER because isert_put_login_tx() always returns 0 on login_complete.

CPU0                              CPU1
iscsi_post_login_handler()
  iscsit_stop_kthreads(conn)
    kthread_stop(conn->rx_thread)
    kthread_stop(conn->tx_thread)
                                  isert_disconnected_handler()
                                    /* state =3D=3D ISER_CONN_BOUND */
                                    iscsit_cause_connection_reinstatement()
                                      send_sig(SIGINT, conn->tx_thread, 1)
                                        <-- use-after-free
  iscsi_target_login_sess_out()
    isert_wait_conn()

If an RDMA disconnect arrives before iscsi_target_login_sess_out()
reaches isert_wait_conn(), iscsit_cause_connection_reinstatement() sees
both active flags still set and calls send_sig() on the freed tasks.

Clearing rx_thread_active and tx_thread_active under conn->state_lock in
iscsit_stop_kthreads() before kthread_stop() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798073391.gi=
t.danjwade95@gmail.com?part=3D3
