Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106181;
	b=ndQnopxo9rdbG0mQ0q3qFZa218hVQ/Cg28izrnWUm8EW1ndEoeY5KKxwWGnF4M0lNPr2
	 8JE7xkw2AaN+eN31xQvyKRFyfTArj9E21soN2PhP4Olt9k/O34vTOs/ysA576jGOICpGH
	 y9poBIT/LHGQx2Y41DdgbDFGTZvDy5YW+ozr8TZJn0vUKrl8nSQbFd7XGAMrBWg+kzKgN
	 PLaAFCQ40fEyomW71Pu7QoDYZh7BmI9pA0GFkb69hJogL7oUYP+ldwUoPnXRmTbZmV9WM
	 lQUemH8bykpAW4ne+UJragH1KBpLZULlX6KgEw4GZY1dU+V6zhsH8S1qCC85n3+L7jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GFFQ+eZ/ZTAIzdh0fLEJug2esMXY/QL8OCaUl9bFGyI=;
	b=sXrPlp44L0PAwfUqaLuhCzqb8AIg6dzlqWdFVsE94R4wzAlGj2UfS8cM+7jZ/mOmfpas
	 0oTTknsrISaTT4/5PJXmdo6X+zgtiNzj+pWS1Cw4jwVzV49ZSjBBebaK8x8pa+8ssBGMa
	 t5oDvcOowo6jS3bmK/QvjJHCmX+xV0/MxQIhRZf1OOAyE/cqADhIrPpqDDWMmThohQ2l/
	 v3qQ42NRcofIRNMzpKh2/s+KPyvdMHySloCfyGcIEzCh5b/yu/6uwhCh8O0Uf/6nsyySb
	 3hUZfabYNXixldk94GT5Nzp58XQkrG2PUuhbqNjvshjUaunyD38lwGi6X8nhHqrNP1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+ldKZZg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFAA606A31A;
	Thu, 24 Dec 2026 09:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+ldKZZg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9A6F1F000D9;
	Thu, 24 Dec 2026 09:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106180;
	bh=GFFQ+eZ/ZTAIzdh0fLEJug2esMXY/QL8OCaUl9bFGyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I+ldKZZgFNrnrYeeo2QiIEYPHtWw6HXV0gHMlLteOQsBdn0RcBIFC0ExHDIe66Oph
	 d3h5hjDWEOgc8QGx+hTzHydq85Mm4+jjh5K8fnMj+pYSOMywSiUDA0pKXt9vxshIhR
	 MDn4nURA//y3wyMpGMK575FGZsbV/7KIyAL2dxrKv41fm0DhDie66yraoqfzGO9QP+
	 24OvyaxpzdFSozKDxgECC202ygpz/OO6gtyOr+obKlUPg8HXxZ0jTT1kfMdBOK5FwO
	 wrIaC9qMFtTRKaOVz1cs6YWasLvgoKvKLxmICmhtlrp4Q16OlQC9M7w5Lh2YVpUMiz
	 45V7dgeT595wQ==
Message-ID: <sashiko-outbox-287166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] scsi: core: Add scsi_device_run_queue()
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Dreschner" <kernel-2026@dreschner.net>
Cc: linux-ide@vger.kernel.org, linux-scsi@vger.kernel.org, dlemoal@kernel.org, cassel@kernel.org
In-Reply-To: <20261224094406.3659364-2-kernel-2026@dreschner.net>
References: <20261224094406.3659364-1-kernel-2026@dreschner.net>
 <20261224094406.3659364-2-kernel-2026@dreschner.net>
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
Date: Thu, 24 Dec 2026 09:56:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: race in scsi_device_run_queue() can underflow
  sdev->device_blocked
- [Medium] scsi: scsi_device_run_queue() races with scsi_queue_rq()
  device_blocked set
--

commit 122081cf863c530d25822d135fb90c98a3f683f1
Author: David Dreschner <kernel-2026@dreschner.net>

scsi: core: Add scsi_device_run_queue()

This commit adds scsi_device_run_queue(), an exported helper that LLDs can
call to clear sdev->device_blocked and asynchronously run a device's blk-mq
hardware queues.

> diff --git a/drivers/scsi/scsi_lib.c b/drivers/scsi/scsi_lib.c
> index ab39514cc0c6b..9b00930bb58b6 100644
> --- a/drivers/scsi/scsi_lib.c
> +++ b/drivers/scsi/scsi_lib.c
> @@ -660,6 +660,32 @@ static void scsi_run_queue_async(struct scsi_device =
*sdev)
>  	}
>  }
> =20
> +/**
> + * scsi_device_run_queue - run the queue of a device
> + * @sdev: device to run the queue of
> + *
> + * For LLDs that refused a command in ->queuecommand() with
> + * SCSI_MLQUEUE_DEVICE_BUSY because of another device, and can accept it=
 now.
> + * The caller must prevent @sdev from being freed. Does not sleep.
> + */
> +void scsi_device_run_queue(struct scsi_device *sdev)
> +{
> +	struct request_queue *q =3D sdev->request_queue;
> +
> +	/* scsi_restart_operations() runs all queues after the recovery. */
> +	if (scsi_host_in_recovery(sdev->host))
> +		return;
> +
> +	/* The reference makes blk_mq_destroy_queue() wait. */
> +	if (!percpu_ref_tryget(&q->q_usage_counter))
> +		return;
> +	/* Otherwise, scsi_dev_queue_ready() could refuse the command. */
> +	atomic_set(&sdev->device_blocked, 0);

[Severity: Medium]
Can this atomic_set() race with scsi_dev_queue_ready() and underflow
sdev->device_blocked?

CPU0                              CPU1
scsi_dev_queue_ready()
  sbitmap_get(&sdev->budget_map)
  !atomic_read(&sdev->device_blocked)
  scsi_device_busy(sdev) > 1
                                  scsi_device_run_queue()
                                    atomic_set(&sdev->device_blocked, 0)
  atomic_dec_return(&sdev->device_blocked)
    <-- underflows to -1

Because scsi_dev_queue_ready() tests !atomic_read(&sdev->device_blocked)
rather than <=3D 0, a negative value keeps every subsequent concurrent
command on the slow path where scsi_device_busy(sdev) > 1 rejects it.
That throttles the device to queue depth 1 until a command completes in
scsi_finish_command() or scsi_set_blocked() resets it, and exposes the
negative value through the device_blocked sysfs attribute.

Checking atomic_read(&sdev->device_blocked) <=3D 0 or using
atomic_dec_if_positive() in scsi_dev_queue_ready() would avoid the
underflow.

> +	blk_mq_run_hw_queues(q, true);

[Severity: Medium]
What prevents scsi_device_run_queue() from racing with a ->queuecommand()
that just returned SCSI_MLQUEUE_DEVICE_BUSY and losing the wakeup?

When ->queuecommand() refuses a command because another device is busy, it
has already released the LLD lock before returning to scsi_queue_rq().
Another CPU completing I/O on the other device can call
scsi_device_run_queue() in the window before scsi_set_blocked() runs and
before blk_mq_dispatch_rq_list() splices the request back onto
hctx->dispatch:

CPU0                              CPU1
blk_mq_dispatch_rq_list()
  list_del_init(&rq->queuelist)
  scsi_queue_rq()
    ->queuecommand()
      /* unlocks LLD, returns
         SCSI_MLQUEUE_DEVICE_BUSY */
                                  scsi_device_run_queue()
                                    atomic_set(&sdev->device_blocked, 0)
                                    blk_mq_run_hw_queues(q, true)
                                      /* rq not in hctx->dispatch yet */
    scsi_set_blocked()
      /* resets device_blocked */   <-- wakeup lost
  list_splice_tail_init(..., &hctx->dispatch)

If rq was the only pending request, blk_mq_run_hw_queues() sees an empty
dispatch list and skips scheduling a run.  CPU0 then overwrites
sdev->device_blocked back to max_device_blocked, so subsequent retries are
refused across multiple timer intervals on an idle port.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224094406.3659=
364-1-kernel-2026@dreschner.net?part=3D1
