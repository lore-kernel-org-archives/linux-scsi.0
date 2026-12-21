Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880966;
	b=dqIjbHgHVuYh5GPJk/7296TwUsW6X5mhRm861keKJSUCfleJMJDCxldf3Phu2rXxYdUB
	 lOMoelnrb/3NiguD9t9rjb4k+fSkb2l1owdbDd5EQYeWga9mz6rpoNB186VK0SPmBAnkT
	 CQ2h6NniNqjG9utYAtjjzWWg7dHp1WY//jArnrMRw3W/ppKriQ7F7lJRERuuYXPhYV60t
	 u27Wn8oJFcnsp7YuAELPJrk/7QYEWHjbi9Lo0ZqqBJjT9ulico/gOf//WqRghIKTCtD0M
	 Hhox8u+Bpu0no7pc/NLhivRXXgGXIsswZDv/hnJkbmKbhDvD2adqFUwjqvhLGTrJFIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pNdhgNW9yjkjf98vVNLDAVx7qw3H5Kf65L/y3t4QaMA=;
	b=5ZspBnIisRyvjva9p19n4L9vyHb0eB8SFcSX4IX4YjD1/Yn7MRwdmWrRjQhJuCHmuiGv
	 ZMedNsyZbwbIfUBzmgYdRnrPMMQxlQtum0UlvFsj4eruh3M5w53KXGejoIqwXNDvqo25v
	 T4GLxfg1dEgOIy2sKSpsL19DOyJyyTNgT2RAIUjdAaSuD4VNTMgsCJPjE7otrGDhpBt68
	 f+cic+il+WSRXYOSDuvqvF+HWXehtzLN/lUaOxJeNKbgh5n+EoGcwqsz49L7M33CYXeCT
	 CvIy+bvtRBBe9nCPHKaqx42BO07yowY6ftPk7dbqwnaQz4bpec+LO5PAgR+KvXaw+aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEO0ApsF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDE1606A31A
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 19:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEO0ApsF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE7031F000D9;
	Mon, 21 Dec 2026 19:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880965;
	bh=pNdhgNW9yjkjf98vVNLDAVx7qw3H5Kf65L/y3t4QaMA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aEO0ApsF8BUII4fjwPc+rqkOB6BxbvW0eXngTuTdeNjQtQbqomW7PopJyyTjLpdvR
	 ppnZtxKK7GKTJgaRbx3t6MH4tNckOjjKCn/GCgIadSKKEY4gEQ1tckqtw8Y9M8Cm4k
	 hVe0dFvolZGr5kXOgfWDYG+eACj86jfGNZBESMI/mlfAEE41uGjTeLZ3cvbs4apiWX
	 HdgXa4Mc+pBQrX1iSjNBz+lCVdMw/NuGk9iwQKYp6iifHACw6qyV6U0o6bbF3Njs2e
	 H5otLHxGNex6YYCGRMkStINpaS5HA/k0hWKXjR2XzAhxYIywSEIz9ZssM2BIkYwdTJ
	 7yua6/SjyqmMg==
Message-ID: <sashiko-outbox-282828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/12] scsi: megaraid_sas: fix memory leak of aen_event
 on cancelled hotplug work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sweeti Vandure" <sweeti.vandure@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222013500.1464892-8-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
 <20261222013500.1464892-8-sweeti.vandure@broadcom.com>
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
Date: Mon, 21 Dec 2026 19:22:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: megaraid_sas: UAF/double-free cancelling self-freeing
  instance->ev
--

commit 7d7e72cd49aa3ebb0f529bee5c11db2fda2c47f7
Author: Sweeti Vandure <sweeti.vandure@broadcom.com>

scsi: megaraid_sas: fix memory leak of aen_event on cancelled hotplug work

This commit clears instance->ev before calling cancel_delayed_work_sync()
and frees ev when cancellation stops a pending hotplug_work in
megasas_suspend() and megasas_detach_one().

> diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/meg=
araid/megaraid_sas_base.c
> index 96b5329d55db2..f7e3ac69f9881 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_base.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_base.c
> @@ -7798,8 +7798,10 @@ megasas_suspend(struct device *dev)
>  	/* cancel the delayed work if this work still in queue */
>  	if (instance->ev !=3D NULL) {
>  		struct megasas_aen_event *ev =3D instance->ev;
> -		cancel_delayed_work_sync(&ev->hotplug_work);
> +
>  		instance->ev =3D NULL;
> +		if (cancel_delayed_work_sync(&ev->hotplug_work))
> +			kfree(ev);
>  	}
> =20
>  	tasklet_kill(&instance->isr_tasklet);

[Severity: High]
Can cancelling ev->hotplug_work here (and in megasas_detach_one()) still
cause a use-after-free, double free, or leak of ev?

megasas_aen_polling() frees ev on every exit path and only clears
instance->ev after acquiring instance->reset_mutex.  If suspend or detach
cancels a running work item, __cancel_work_sync() runs enable_work() after
__flush_work() returns, writing into freed slab memory:

CPU0                                    kworker
                                        megasas_aen_polling()
                                          mutex_lock(&instance->reset_mutex)
megasas_suspend()
  ev =3D instance->ev
  cancel_delayed_work_sync(&ev->...)
    __cancel_work() -> false
    __flush_work()
                                          instance->ev =3D NULL
                                          ...
                                          kfree(ev)
    enable_work()  <-- use-after-free

Because instance->ev is accessed without locking, the double read can also
reload NULL, or pass a freed ev to cancel_delayed_work_sync() where the new
kfree(ev) can double free it or free a reallocated slab object.

megasas_service_aen() also publishes instance->ev before INIT_DELAYED_WORK()
and schedule_delayed_work().  If cancellation runs in that window,
__cancel_work() disables the work and returns false, so
schedule_delayed_work() drops the enqueue and ev is still leaked.

Since struct megasas_aen_event only holds hotplug_work and instance,
embedding the delayed_work in struct megasas_instance and cancelling it
after stopping interrupts and isr_tasklet would avoid the allocation, leak,
and use-after-free races altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222013500.1464=
892-1-sweeti.vandure@broadcom.com?part=3D7
