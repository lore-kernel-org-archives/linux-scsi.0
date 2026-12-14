Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237825;
	b=Q5fmjDbqMhCz2wh0cybs+9sCttlyI+0CfIbv0T6QVZBoBDoLWRwyaKS6L3UlKlxgy2+N
	 z7aCvdfA+Oyj2kagOc3vC5TwcjAD/GWbVR/U8ZI+NsmSfCca1t0lf+BySDWwWGyGfXxWR
	 B6392jRINZxiyqB7S+2S5htkJQ0QVE3d33rco4HPZEGmtI8Y6ayMbr+6B6Sl6iO/D7OqW
	 gChORcm2NHW5lBWJ4Z/9bYsIqLnWKGo0GJh3KSnVGzGuPvc30BickGUy6WzAOg6+AH6xJ
	 VASmlChAYcJlALf6fzojf7RJB90YtEDLIO0ISUP7A3ojUfDT/M/tZUfT3ao0V9FGzuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237825;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F7SxqganXAtnCJJZO2HyVLWKbG/eZDJkG5K8Zpw3+7Y=;
	b=WSOBnPjTBYqOVoXbhnK1Ibz9yMzQCfft2nmmAYj6yS2KdGbyOUEDEoDf926Mg2Aqw8PA
	 gJCaSatUbdibymapomUh3UqM70WlsHckjqgSJPp3z/ZD3PF1eAXCw9BP3AmarAEXG2HUc
	 d0oRspPglRb0EAORBVgQCplA+DVlX8UT7V6HYRfPHEzSgBahFHU9eHomog6k/3DxVsTJx
	 8Z/d6vDSw5ZBodaHEnflQJqvDWJQDlpoCQ4P5cRN1h52914s8dao9BLBi5kPP0kQzH8vB
	 eZb1G9UOuqVUMpmIlUn3cPRUFQll1XHH6uOnsrarjRhrmeGAxpAfdxmRGwOY3OFl+bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEorGHVs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F5C606A33C
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 08:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEorGHVs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4517E1F01565;
	Mon, 14 Dec 2026 08:43:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237825;
	bh=F7SxqganXAtnCJJZO2HyVLWKbG/eZDJkG5K8Zpw3+7Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XEorGHVsrfkWAfQwvOIOPY6YiFGkAlXr85u9vTp7tlFBg11nf3bmdzYj2vn4vzUKF
	 D4PngE+I48lIux/+aeT3oJVQ3ftZyUcuXwPoyTiwraFw/A1T2f5RZrtHADviAVqASR
	 ojQ5HdP3Jk2BzhLnEoJX0qUIca4xVneIqXalm71R2JKVeYSMAa5myvpgbKA09Adr9q
	 phbypTq7YQN1xEQ7cUNCUFEzBzp8zT6EEFAYUbQxCqO1Ic8KYEEgxxD0mziB9wH/u2
	 dZTXjCZVzK76En4J66LWCgMtGVcxKpYQvrSWz81gjySR4vONrTKhcu2E1BdVa8jGrw
	 PLPah1lRVYVVQ==
Message-ID: <sashiko-outbox-268145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: ibmvscsi: init event pool before registering the
 CRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-scsi@vger.kernel.org
In-Reply-To: <20261214082945.2497672-1-yuanfuxie@stu.pku.edu.cn>
References: <20261214082945.2497672-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Mon, 14 Dec 2026 08:43:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ibmvscsi: inverted ibmvscsi_probe() unwind frees pool
  and CRQ early
--

commit 3016feb40feac8a77ef0b83ca9b01259ff2d434a
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

scsi: ibmvscsi: init event pool before registering the CRQ

This commit moves initialize_event_pool() ahead of ibmvscsi_init_crq_queue()
in ibmvscsi_probe() so the event pool is allocated before CRQ interrupts are
enabled, and releases the event pool if ibmvscsi_init_crq_queue() fails.

> diff --git a/drivers/scsi/ibmvscsi/ibmvscsi.c b/drivers/scsi/ibmvscsi/ibm=
vscsi.c
> index 4ecd3db088751..344ca46dd34f9 100644
> --- a/drivers/scsi/ibmvscsi/ibmvscsi.c
> +++ b/drivers/scsi/ibmvscsi/ibmvscsi.c
> @@ -2265,15 +2265,18 @@ static int ibmvscsi_probe(struct vio_dev *vdev, c=
onst struct vio_device_id *id)
>  		goto init_crq_failed;
>  	}
> =20
> +	rc =3D initialize_event_pool(&hostdata->pool, max_events, hostdata);
> +	if (rc !=3D 0) {
> +		dev_err(&vdev->dev, "couldn't initialize event pool\n");
> +		goto kill_kthread;
> +	}
> +
>  	rc =3D ibmvscsi_init_crq_queue(&hostdata->queue, hostdata, max_events);
>  	if (rc !=3D 0 && rc !=3D H_RESOURCE) {
>  		dev_err(&vdev->dev, "couldn't initialize crq. rc=3D%d\n", rc);
> +		release_event_pool(&hostdata->pool, hostdata);
>  		goto kill_kthread;
>  	}
> -	if (initialize_event_pool(&hostdata->pool, max_events, hostdata) !=3D 0=
) {
> -		dev_err(&vdev->dev, "couldn't initialize event pool\n");
> -		goto init_pool_failed;
> -	}
> =20
>  	host->max_lun =3D IBMVSCSI_MAX_LUN;
>  	host->max_id =3D max_id;
> @@ -2329,7 +2332,6 @@ static int ibmvscsi_probe(struct vio_dev *vdev, con=
st struct vio_device_id *id)
>  	scsi_remove_host(hostdata->host);
>        add_host_failed:
>  	release_event_pool(&hostdata->pool, hostdata);
> -      init_pool_failed:
>  	ibmvscsi_release_crq_queue(&hostdata->queue, hostdata, max_events);
>        kill_kthread:
>        kthread_stop(hostdata->work_thread);

[Severity: Medium]
Can the add_host_failed unwind path still use-after-free pool->events and
pool->iu_storage?

Now that initialize_event_pool() runs before ibmvscsi_init_crq_queue(),
add_host_failed still calls release_event_pool() before
ibmvscsi_release_crq_queue() stops the IRQ, srp_task, and H_FREE_CRQ.  If
scsi_add_host() fails (e.g. max_requests=3D0), an early VIOS event can race:

CPU0                              CPU1
ibmvscsi_probe()
  ibmvscsi_init_crq_queue()
    vio_enable_interrupts()
  scsi_add_host() fails
  add_host_failed:
  release_event_pool()
    kfree(pool->events)
    dma_free_coherent(iu_storage)
                                  ibmvscsi_handle_event()
                                    tasklet_schedule(&srp_task)
                                  ibmvscsi_task()
                                    ibmvscsi_handle_crq()
                                      pool->events  <-- use-after-free
  ibmvscsi_release_crq_queue()
    free_irq()
    tasklet_kill(&srp_task)

Until H_FREE_CRQ completes, the VIOS partner can also still DMA into the
freed pool->iu_storage pages.

Because early VIOSRP_CRQ_INIT can now reach ibmvscsi_send_srp_event() via
init_adapter() -> send_mad_adapter_info(), an evt_struct->timer may be
armed on hostdata->sent; add_host_failed never purges hostdata->sent or
calls timer_delete_sync(), leaving a live timer into freed pool->events.

kthread_stop(hostdata->work_thread) also runs after
ibmvscsi_release_crq_queue() frees queue->msgs, so an early transport
event or timeout waking ibmvscsi_do_work() can still touch the freed CRQ
page in ibmvscsi_reset_crq_queue().

Inverting add_host_failed to release the CRQ, stop work_thread, and cancel
armed event timers before a labeled release_event_pool() would avoid these
teardown races and drop the duplicate inline release_event_pool() in the
ibmvscsi_init_crq_queue() error path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082945.2497=
672-1-yuanfuxie@stu.pku.edu.cn?part=3D1
