Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831779;
	b=vwmydCxMKy0zYL3ddovxGOJNQOJRqWawQJURJfh3HhxG0LOHNR5lU1VE2sqlqHKjwpca
	 iy9TWT5OD71nT23HAFC7iTJpjZrcMr0OSoyraF9q1wc5kzfOucM6hedDPlhX1vBmzKZAv
	 MZjGKaQJtK63LMQZiUphHh9NOlc3qi0fwbaQTxbEgPdrwXNeQO0p7Ay4mxIzzXcKp5F3H
	 G6XV3xH05rOOh+eRo06k8almD3h5YsEuLFVjpVgiwwiMqZBtFVemyrS6UnIjKLNqZs3XG
	 OSKj+a8h01cYJ1blQdEc+EpTsQr594vikwcg0rbqCUgHKsWHsKfYlbAuqy7qMFGIQ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UwSzqYJaUXwwZimtwLT0G02F5QMQQo0wPUQJ9RL20GI=;
	b=MeoxL7HOzwxuRGMO5K3SSvv+qI/DyGfnLJTYdjU3Vt/zqYujvnSeT50Ho23IRqDWecAc
	 LG/WeLoZdNWbFLeAXwMsk2jNggTHeXNgv7Fn3TDMFOGCuMu966bC7Muu1yo6c9XksmdJu
	 IlB2KJqiqrhIOhdv9qMbxs2cmfbVWbEZiBbpgiA/TMULyrQatMvlOX/QgyrbHVCfp+41I
	 hGwvdcH957q3bYPUca13IdJlZRY3xA9CEmpYYmbAagPhiTtHSU3IOuLW/+Y2iNgEHGhJB
	 ryHi2juNcM6bjiU7WmWfK696kF8vF3fquvqhnglrr4Re6dqA9DXhXdzYs/XSa4RhN2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPxjBH4B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0063606A31A;
	Mon, 21 Dec 2026 05:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPxjBH4B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AE491F000D9;
	Mon, 21 Dec 2026 05:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831779;
	bh=UwSzqYJaUXwwZimtwLT0G02F5QMQQo0wPUQJ9RL20GI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZPxjBH4B4EFIJ4rd5H6H6IJrdNWtRrTPLU2VGlX0J+UtGiW5pbuBqeWAbxdSB7Tk3
	 z469JloV/c2a7PZbdbU7VS7FxKCuJ7DshqUN2qqImP2C7gpCL2BcQsWgTOmtDoVPlL
	 ScJ6UwM6gfVeWwUFghnRQwxx8Z9AtudGupm1eD942qiKyyFFABjfzRb62CDXGanXos
	 LUbyjeBgDfc8WrZacmNDmfKUUqVBvK8G3qvm9UfBh8dka8EdzzlSttrXjA9pzpWl1q
	 xcye0j4EzKIvocj1O3v4l1zwqbQoxiufvh+xM8Wn6FaGwUX74dJfNOhIWU3wJ9hcCu
	 YNiDSNkaUUEGQ==
Message-ID: <sashiko-outbox-280987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: target: defer PERSISTENT_RESERVE_OUT execution
 off submission workqueue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <179782980660.186134.8180756421319047578@whu.edu.cn>
References: <179782980660.186134.8180756421319047578@whu.edu.cn>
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
Date: Mon, 21 Dec 2026 05:42:58 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] scsi: target: AB-BA deadlock on lun_reset_mutex for deferred
  PREEMPT AND ABORT
- [High] scsi: target: missing CMD_T_COMPLETE/CMD_T_STOP sync on PR OUT
  work error path
- [Medium] scsi: target: missing abort/stop check in
  target_scsi3_emulate_pr_out_work()
- [Medium] scsi: target: undrained system_percpu_wq PR OUT work on
  target_core_mod unload
--

commit 9f663bc13cdf4d478d4b6b23039b5d24d1cadd2b
Author: Keqin Zhang <2024302183046@whu.edu.cn>

scsi: target: defer PERSISTENT_RESERVE_OUT execution off submission workque=
ue

This commit defers PERSISTENT RESERVE OUT execution in
target_scsi3_emulate_pr_out() onto cmd->work via schedule_work() so that
PREEMPT AND ABORT does not flush its own submission queue work item in
core_tmr_lun_reset().

> diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core=
_pr.c
> index ca1a2802aa228..88110b8bdc86e 100644
> --- a/drivers/target/target_core_pr.c
> +++ b/drivers/target/target_core_pr.c

[ ... ]

> @@ -3739,6 +3740,33 @@ target_scsi3_emulate_pr_out(struct se_cmd *cmd)
>  	return ret;
>  }
> =20
> +static void target_scsi3_emulate_pr_out_work(struct work_struct *work)
> +{
> +	struct se_cmd *cmd =3D container_of(work, struct se_cmd, work);
> +	sense_reason_t ret;
> +
> +	ret =3D __target_scsi3_emulate_pr_out(cmd);

[Severity: Medium]
Can an already aborted or stopped PR OUT command still execute its
reservation changes here?

While cmd waits on system_percpu_wq, it stays on state_list with
CMD_T_ACTIVE and CMD_T_SENT set, so a concurrent TMR or
transport_wait_for_tasks() can set CMD_T_ABORTED or CMD_T_STOP.

Unlike target_tmr_work(), this worker does not check those flags before
calling __target_scsi3_emulate_pr_out(), letting an aborted command
mutate reservations or write APTPL metadata.  An early exit will also
need transport_complete_task_attr(cmd) to balance target_execute_cmd().

> +	if (ret) {
> +		spin_lock_irq(&cmd->t_state_lock);
> +		cmd->transport_state &=3D ~CMD_T_SENT;
> +		spin_unlock_irq(&cmd->t_state_lock);
> +		transport_generic_request_failure(cmd, ret);
> +	}
> +}

[Severity: High]
Does calling transport_generic_request_failure() directly here race with
a concurrent abort or fabric stop?

transport_generic_request_failure() checks CMD_T_ABORTED without
cmd->t_state_lock, never sets CMD_T_COMPLETE, and leaves cmd on
state_list until transport_lun_remove_cmd():

CPU0                                CPU1
target_scsi3_emulate_pr_out_work()
  transport_generic_request_failure()
    !(transport_state & CMD_T_ABORTED)
                                    core_tmr_abort_task()
                                      __target_check_io_state()
                                        transport_state |=3D CMD_T_ABORTED
                                      target_put_cmd_and_wait()
    queue_status()                    <-- abort missed, no aborted_task()
    transport_lun_remove_cmd()

Because target_handle_abort() never runs, an iSCSI connection drop
before status transmission leaves iscsit_release_commands_from_conn()
hanging in target_wait_for_cmds() with cmd_kref leaked, while the TMR
stays blocked in target_put_cmd_and_wait().

transport_generic_request_failure() also ignores CMD_T_STOP, so a
failing PR OUT during ERL2 recovery still calls queue_status() and
clobbers cmd->i_state.

Completing via target_complete_cmd_with_sense() instead would set
CMD_T_COMPLETE and check CMD_T_ABORTED and CMD_T_STOP under
cmd->t_state_lock.

> +
> +sense_reason_t
> +target_scsi3_emulate_pr_out(struct se_cmd *cmd)
> +{
> +	/*
> +	 * Defer PR OUT execution off target_submission_wq so PREEMPT AND ABORT
> +	 * can safely flush submission queue work items in core_tmr_lun_reset()
> +	 * without self-deadlock or inverting dev->lun_reset_mutex against them.
> +	 */
> +	INIT_WORK(&cmd->work, target_scsi3_emulate_pr_out_work);
> +	schedule_work(&cmd->work);

[Severity: Medium]
Can unloading target_core_mod race with target_scsi3_emulate_pr_out_work()
still running on system_percpu_wq?

target_core_exit_configfs() and release_se_kmem_caches() destroy
target_submission_wq, target_completion_wq, and xcopy_wq, but never
drain system_percpu_wq.  If a worker is still returning from
target_scsi3_emulate_pr_out_work() after dropping command references,
rmmod target_core_mod can unmap its module text underneath it.

Using a module-owned workqueue drained during module exit would avoid
this use-after-free.

> +	return 0;
> +}

[Severity: High]
Does deferring PR OUT onto system_percpu_wq still leave an ABBA deadlock
on dev->lun_reset_mutex?

Because cmd stays on dev->queues[i].state_list after
target_scsi3_emulate_pr_out() returns 0, flush_work(&q->sq.work) in a
concurrent TMR_LUN_RESET returns without draining it.

core_tmr_drain_state_list() only skips prout_cmd =3D=3D cmd, so it selects
the deferred PREEMPT AND ABORT command and waits for it while holding
dev->lun_reset_mutex:

CPU0                                CPU1
----                                ----
target_tmr_work()
  core_tmr_lun_reset()
    mutex_lock(&dev->lun_reset_mutex)
    core_tmr_drain_state_list()
      flush_work(&q->sq.work)
      __target_check_io_state(cmd1)
                                    target_scsi3_emulate_pr_out_work()
                                      core_scsi3_emulate_pro_preempt()
                                        core_tmr_lun_reset()
                                          mutex_lock(&dev->lun_reset_mutex)
      target_put_cmd_and_wait(cmd1)

 *** DEADLOCK ***

This permanently hangs both workers and wedges all later LUN resets and
PREEMPT AND ABORT commands on the device, while pinning cmd_kref,
lun_ref, and cmd_cnt so teardown cannot complete.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782980660.186134=
.8180756421319047578@whu.edu.cn?part=3D1
