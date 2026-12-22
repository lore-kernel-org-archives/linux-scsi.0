Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797968151;
	b=0ggMVjzHkbL1HxV5p7a4Oy4oJT4uQrRNeizgjkU5dJrBMefu1Wp1eYshIc8zgWPFjw0j
	 8rcVwjdHEfq2NcgpBxGOhee6VbtAVGqv1zS/aEyx6A6vbrT9/o+rnfwhpSqjj+eclgH3+
	 skTpgHjE6xSN0K58Yf435fHgYxGK6sF+Zy3EWrVIuWPnME1DgehMEB4CUzIwV1l686xtU
	 pRI1RUQ4D4+c3Agu1itL7TZ2lojpYp3cyZsmU2tbKN+qc6k5cG49gpNql/zojjH9pLcPd
	 TF+LJ8xsTlSyOcwaqiGhC80bCex8dYUQ5KglV6Q3sAUNfoK3vi+RPHTxDLWNgmunZcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=GH5uuH8zM1/lalcSgB8gU9nl5fEbCp0XpYpRX6ugaOo=;
	b=LptBcZYpNYODs4/PgdY+0Di3ZyjWHdJNllOQqtHapVGUMSS70LtlHv83YRo/1Fw38haT
	 1LLB0Qgfyxmv7YoN7DK3zvNre3eq1HQ3HY5ohdngt+31rhU0bwJjJM1ApkvDpB9mUNn/V
	 dUh6+jVh0s3xKgKegEy+VYiiMQy86ammMj8Y9plejipoKYdoWoUnGL1ggaIJFgKIXzlj3
	 Bwz13QA5cGMTFR+FyE3RRkPXETgi1LkpwyHTW0miZuUL+Pw42wwj3HbpAzAZF0Rt7Qe3e
	 Fw6efZ9X0qGLf+/n2Fh4DjX9QfeDuLe0iggWQnKF0YV/1EjpyF6twwEjwPuyy38Nyxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T2ToeAnU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0053606A31A
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 19:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0053606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T2ToeAnU
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1391450a12.2
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 11:35:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797968149; cv=none;
        d=google.com; s=arc-20260327;
        b=kMQPPaHMhss+uNKvMn+xTz4V0yFSaKd8ZHu9j/sAbhg9p0N0HK7elSH0PWye870eNw
         QEJ7ygTzyrCEf3KbLg6EyU24zm1Pw8eJqpQTdGDhdsm4m/ok5yDadGzLFKEQOx0/ZLud
         avPrNg+E1d9O1/0oYdZlpYl8E7KA0d5kBsTcw+b24e6htw9mA7e0Hj3Z+h1JthaO+FEC
         IoJ9LdZKbdZT3/WpU7PftZyKD4NWUgIvvMwjjwg0Q5Xea6M+bCRZGsypA6eZut31/YPt
         PuOYwd0nBvmoDWzCUxaHbgFXtfGwthwGJu73ubu5VMlsoRsyJ9klol2YGmMVTx6ZVcOX
         bw0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GH5uuH8zM1/lalcSgB8gU9nl5fEbCp0XpYpRX6ugaOo=;
        fh=8wIEcQbT6zGRtFtCRfxUge2qbJ+EHQnb/YsfZ3fG2B8=;
        b=HKISBWrsFmGaEEcuYyWBiUNKf0xhtt6icX28dbTuFbqCRv3Zh8MhUX1tFKMHWUebDH
         r2lq1e8x6+z9BOLrlju3R5qVM49q+Bqlx0vuKVqYTeUW0TDpby/MgF5tbeWr/IhHysm2
         xjm9hpjROke+ECRwEXTsI4Y1FxnTlt8uUmGgzXaW3ZMvnzdINomytlF64Xk/GGwWFvEb
         tOxZStdTgFsMWp6H+yMe5R7rF/kIT5HTUbnEKvBBdbUeNkawdVhj3gGyzM2jC+AQLv+C
         3Y0n/I17sdBQ/KLU6i5M6csUMs3rNivb4E/T09mzV7mmQE4+AKa8HCI3BQv+R+Qgy8ua
         4bAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797968149; x=1798572949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GH5uuH8zM1/lalcSgB8gU9nl5fEbCp0XpYpRX6ugaOo=;
        b=T2ToeAnU9G77UM4l/A8lWL4WaP9YxUPSv5nziP3gLdHqndv4aT/mGs6y9QHA2SyiEq
         w6q6aHR3AAPwRtDRBAofle3W+F4OR4+OvHc/AQcobNDaReCt+n2buSuorQ979vgdOHMI
         G+td8ETS99hYpbGKGoijSVwb4rrTOfTv4/NyHbhnGcRbkLl73txUpKrbvQY6QH4Opfp5
         4GXNE3iN4RoktO/HuUp9qEXsZ87hZr+tIGP8IUtwtHkA+hRe/HmG7t8p1ZowNVkTVQ0w
         1dNFT2JpHe6Clt0kEWcjjI8X2sBTMoSkcPpWNET+/5QGmJxaqMnccGQRugReo6abQrvG
         2Cuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797968149; x=1798572949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GH5uuH8zM1/lalcSgB8gU9nl5fEbCp0XpYpRX6ugaOo=;
        b=EXMkoim9kuyzvBwm+k30tdh0+YxGBpSjZclBKWvrbHw2gvYY5NeF72F5uS0S8z4E2s
         zzht4xvKtTKD8V5HDzB7Om9CGbhzGyQJqicvKw0tOO21PD05Fm2NuFAxl6oD6j42S8nx
         pO6+xo5UniPVYAUCcWKNxGkLJV8plMvApcecQ1YJvN4yB8EwJFHK6x/8rDedcRPFzkDh
         aDudzgp5sUqZ0CPC136qOM/TPcNGcxnacis9D1Z9c58mSorcjOl40a+lUIF0+e1QxJMS
         POlkd2suXRVc8Ixvob3fmPhDCqCZ82+9PkyUPLW6lhYwRyY/oDB4RYhFMJNFAqLyj0uk
         ytjA==
X-Gm-Message-State: AB4q+uF52x4PyvG7yRXZ6batOhEeptuNyHZKDSGRvNj3ShTbSt7y+n2I
	QQKbHYV9zU3XhwduxE6M8jSJ/XYMRlbIHv0bT0ZbqhSm9xGZyaplgE0Y29lnqPcC486MqZWVm0y
	RPopmSIs+ga9ZOuRkloq3049UoFobXAPyfgIh
X-Gm-Gg: AZFdTZeUkLC3fn4c8D1dph3Tn8mS38DoVjjynbPsa/8oiP5kTln5DjclqGogsPfXQzW
	1IaYaQOEAoLDPGC4TsnqDoJejrH40RAq3af9snQZIYnSvxP4zKHOPgyl+yTvPZHRhhFqPqPzX7D
	wf8yBMQo3T8MHV9fcDp/ERDgMOBQID8UH91K1KGrAXxpo4KKY6uv5g2HMoLKv7nfg/LjyJDAJ2p
	o0OFmfQJI3aU8OKxsdDEHDBFcTYagcfNCYrn38Fs+X+wAZML8JzXhTFUHSvAT5kwfUm9U3yDjz7
	S3uI54E5vE3NpStcvPs79rErPaiur7S215DluKy+9inWAW33D7/cfpodJulUA3xgbKNnCW6Ontd
	yZ3oYlEajpm57zjk8IbDzprQYKfzCG3GJN3ln/tQbpz7CEa5y6duLhiA/vfI=
X-Received: by 2002:a05:6402:4513:b0:6ca:743e:f29b with SMTP id
 4fb4d7f45d1cf-6d30083af83mr2034121a12.36.1797968149159; Tue, 22 Dec 2026
 11:35:49 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
In-Reply-To: <20261213233022.89178-1-nkirkland2304@gmail.com>
From: Nigel Kirkland <nkirkland2304@gmail.com>
Date: Tue, 22 Dec 2026 11:35:37 -0800
X-Gm-Features: Aa3M54runk23fBaVWx9NEKbRXVwEAdnoK1qYH0sSheB91UWgbICB3Y1MXLICDPY
Message-ID: <CACnqm7-6_gJneCt9QHkJwhUaEJaDZQk_xAnQSp_d_WK=2+XPaQ@mail.gmail.com>
Subject: Re: [PATCH 00/16] lpfc: Update lpfc to revision 15.0.0.2
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com, paul.ely@broadcom.com, nigel.kirkland@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 3:05=E2=80=AFPM Nigel Kirkland <nkirkland2304@gmail=
.com> wrote:
>
> This patch set contains important bug fixes related to cleanup
> handling in both normal and error paths, and removal of outdated
> and unreachable code. The max_luns default is increased and
> future monitoring of CMIS-capable SFPs is enabled.
>
>
> Nigel Kirkland (16):
>   lpfc: Prevent premature fabric controller node release in dev-loss
>   lpfc: Improve handling of fabric controller FW registration failure
>   lpfc: Fix potential stack overflow in lpfc_decode_firmware_rev
>   lpfc: Remove RPL ELS handling
>   lpfc: Improve lpfc_issue_ct_rsp error exit paths
>   lpfc: Range check user provided tag before use in lpfc_issue_ct_rsp
>   lpfc: Rework calls to lpfc_check_unload_and_clr_rscn() helper
>   lpfc: Prevent refcnt leakage via lpfc_els_rsp_rls_acc error exit
>   lpfc: Improve locking in lpfc_els_abort error exit path
>   lpfc: Remove VMID DALLAPP_ID command handling
>   lpfc: Refactor VMID locking and resource cleanup
>   lpfc: Strengthen non-atomic checks before decrementing nodelist refcnt
>   lpfc: Use the fc_nodes_list_lock in nodelist lookup helpers
>   lpfc: Increase the max_luns default value to 65535
>   lpfc: Add support for CMIS_RAL_ACCESS mbox command
>   lpfc: Update lpfc version to 15.0.0.2
>

Analysis of the sashiko findings confirms a mix of valid issues that we wil=
l
address in a v2 patch set and some concerns that highlight preexisting wind=
ows
for a race involving ring lock where improvements are made, but more comple=
te
changes will be provided in a future patch set due to the amount of testing=
 that
would be prudent.


>  drivers/scsi/lpfc/lpfc.h           |   1 -
>  drivers/scsi/lpfc/lpfc_attr.c      |  48 ++---
>  drivers/scsi/lpfc/lpfc_bsg.c       |  15 +-
>  drivers/scsi/lpfc/lpfc_ct.c        |  79 +++-----
>  drivers/scsi/lpfc/lpfc_els.c       | 277 +++++++----------------------
>  drivers/scsi/lpfc/lpfc_hbadisc.c   |  29 ++-
>  drivers/scsi/lpfc/lpfc_hw.h        |   4 +-
>  drivers/scsi/lpfc/lpfc_init.c      |   3 +-
>  drivers/scsi/lpfc/lpfc_nportdisc.c |  27 +--
>  drivers/scsi/lpfc/lpfc_scsi.c      |  15 +-
>  drivers/scsi/lpfc/lpfc_sli.c       |  11 +-
>  drivers/scsi/lpfc/lpfc_version.h   |   2 +-
>  drivers/scsi/lpfc/lpfc_vmid.c      |   7 +-
>  13 files changed, 193 insertions(+), 325 deletions(-)
>
> --
> 2.38.0
>
