Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.178.238
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796131375;
	b=HCJEib/emnuk8nMAT8roqj0PKwcsnywU7Wp+k9G7FK3SqGC5KSyD5IZ8GdxzGLt3P4VN
	 hIoyM43xSOWnBGTBmLLqR1e5FgD4QN2pnleHe62lcsqttiQJ56pZh20TKQkYCtEL4D5jh
	 pPw1tBpR8icFXLG4xn4vFKQRdUHlmQ909t06vtxN8d1LlwvIviqcBa0mcdcUDXf5wwLX9
	 tcdJt2fBWAS1gowCQyf883n+OUR0TadfSPMCb+9f/huS/apvILS9VHzPi9thox4trwdc4
	 eLhmGPeopwqotnBJNGC34AaSk4wvQSwK1Ni9xifGW8C74drK4Mzx+QVTyTSXZHhmtHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131375;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=asya9POwo7VQKaljDQXkbenDJqoVmvzVEFRepEcFGpU=;
	b=gDF+X96d7NReIlFDdG5egFLHFoRmKGHGaoNLpNDGckTa0ApkWvfOWwSGUQVMBQV5WB7G
	 +ZEbPKcaPXayue++MwenK2L7ob4hy/ntvIuIONg5d7uRP5G1guH8PRXKvSISTfLFak5Nl
	 p64WNpjELhdHxYZmaNrGXqyZvsWLebNHQlyZrCCuXmUpr8vPekQVQH7Fy44R29WSTim/T
	 Ws1NpTTHKM1g8eazr94ShuIc4SspRrhe86fy3+IsU9CFXjJloDA1N9jKBF2fRwb20Lqpr
	 0nzdVj53QnbFyUJHOvcSMExI9LKHbTwVBJIDktISGLQbHJqKhRj6hf8XvUBYLYY5cxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=windriver.com;
	spf=pass smtp.mailfrom=windriver.com;
	dkim=pass header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=r+rXcWQT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.178.238
Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A62B606A31A;
	Tue,  1 Dec 2026 13:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A62B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=windriver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=windriver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=r+rXcWQT
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D2iSi2094269;
	Tue, 1 Dec 2026 13:21:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=asya9POwo7VQKaljDQXkbenDJqoVmvzVEFRepEcFGpU=; b=
	r+rXcWQT17ZEnWmVWxjhItWpZryEbPQSwDerVJ9TxwxrdQ0GduFQnyrW/v0bePAI
	OpqSBWJM4gCsU7ef82ASmRfh4ApgGoVYpOvaDKIZ0kVA6nT5gYjuUejV/VpRHOSn
	b4hKMTFa3hf3Rm5fRte+lBAPZrvimd0UD6G7mNalj8K8GM76ZASc7i7/iOdjlV78
	TxekN4J8wNvG0rOayG4TrYh1etyAH4LbPUgBXWHv8croq4Dt2H2TKU3RKvW25WgO
	VC//UbMmxKlkrK36rxJAbslfds1t74T0E/4M2hnI1QZMq4GvTJaKC+NkoLFSRoXK
	PpFo4cIo0Atf/fMc0KzUNw==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11023102.outbound.protection.outlook.com [40.107.201.102])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7nx74py4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 13:21:23 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B59uQV3/NnMXqDfldTnyYaUKqDF0NVbWOZ7ymSrlGbsXT1CLEZ1nebAcWVUYl4TGtYLJIAwqA2WxWjtAodh0/daHoEDhzElHbc3/N+eK8rTl+A7HousK0K9R6oJoOemVd9XMpkevTXRpJm7N6UptqNZQE5jZW45fzdmrOTzbdaVXyyAIA3QjcVFS0QWMtYYe7yBCQtNcPINkJ6226nQfGr9JSaii4ym9AKVyXSn8w1GbVa5fudixblT8M+EsS+OkRy40hB+KvjloAU4EYHNv5jHb2pAfbVnRRnZKNHJgRkCNlAwCdYpOuaFodgkaYNQPvw0Anb4IaE3GcWT1q68IFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=asya9POwo7VQKaljDQXkbenDJqoVmvzVEFRepEcFGpU=;
 b=d4Evc7aeUSafpNoiz4FmvvbZ91yRhc/UtqrxFU6FSy/pGQc0NALlSOnXKNailcLQZ9t7Ga3lOhYdQorHy10mGSlUEOSA7b7L7B4NB3Hghdf+QQigxk/sw9WGiUOUVz9VmYNXjQXUviYxZBJ2Pebu3oBsF6zKJaqAlhfcX36MKiTqs1OWMobrFSHi0G4XJ8rNXgbio7w7cPmYJu1H2GF1UgzF0rpeftgp09Vg6bQqGHDx1Rs5l7nExpljSDb48az0Mbdt4gdxI/v0f54epdDlVqPUjRrYXEaBXgDgLj8vZtBpGv33QxEYPdWmJRnK38H1Lz2MWQu9ABQvzvMYl0kX+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com (2603:10b6:a03:4cc::8)
 by IA1PR11MB6195.namprd11.prod.outlook.com (2603:10b6:208:3e9::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 13:21:17 +0000
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced]) by SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 13:21:16 +0000
From: Ionut Nechita <ionut.nechita@windriver.com>
To: atomlin@atomlin.com
Cc: James.Bottomley@HansenPartnership.com, aacraid@microsemi.com,
        akpm@linux-foundation.org, axboe@kernel.dk, bigeasy@linutronix.de,
        chjohnst@gmail.com, corbet@lwn.net, dwagner@suse.de,
        eperezma@redhat.com, frederic@kernel.org, fuse-devel@lists.linux.dev,
        gmaglione@redhat.com, linux-block@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        marco.crivellari@suse.com, miklos@szeredi.hu, mingo@redhat.com,
        mkp@kernel.org, mproche@gmail.com, neelx@suse.com,
        nick.lange@gmail.com, peterz@infradead.org, radu@rendec.net,
        rishil1999@outlook.com, sean@ashe.io, stefanha@redhat.com,
        steve@abita.co, tglx@kernel.org, tom.leiming@gmail.com,
        vgoyal@redhat.com, vincent.guittot@linaro.org,
        virtualization@lists.linux.dev
Subject: Re: [PATCH v18 0/9] blk: honor isolcpus configuration
Date: Tue,  1 Dec 2026 15:20:56 +0200
Message-ID: <20261201132056.41555-1-ionut.nechita@windriver.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130212830.373057-1-atomlin@atomlin.com>
References: <20261130212830.373057-1-atomlin@atomlin.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VIUP296CA0156.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:35d::6) To SJ2PR11MB7546.namprd11.prod.outlook.com
 (2603:10b6:a03:4cc::8)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB7546:EE_|IA1PR11MB6195:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f7290d7-42c9-4670-7782-08df4fadfa94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|52116014|7416014|23010399003|366016|1800799024|56012099006|11063799006|10067099003|261026121527099003|261102123227099003|261021121427099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	iaVSsvrAnMXCAgvZ8KIzJ6TXAP154vJJmplllco72E0oOluaLIPfnU/cbeaVlgP/X4U+LISxXEd1u5DYJIslncGCuLDQQcPg/4DgTOAkTvRj1E3Asv/m4XmTC3TNH7WxebDT24oGQ/cfYWbPornUsChexrbLEIDnCdxvqB39IcM4kT3CYBtGpSUkhQ8Xik9vY/4dsP7idR4SFxkv4oGKSQT7St+CIF4TIAaCVfl1hnfI+vmj+F7Y6eUrFPBrpqOJ8Qb3WvoI6X5lcjVJYjH0/GSJhHfampa3uGTUz0hqnRHLWUcGrcFA3H6SRWj9o1LRUvhbL6EIWZ5VE8G3RIJYjLXRXNd/W40kJR2dW2Po0kUYAFp8lSn3UXAEiTdZ7UM/XwpQgc4zsic+HbS/f/verW9zS+3Wv+6BOL62Uh6R7B/l5ojQeY9RHOyewbbxTOwtdHYzMtxpAhld4AqTJTC/wKV8gqLSI7gXrrMGiD+78gg+DevuocDpKqPGynz0vhmeuEoohSNixzS8KXOKD8YHs4P1ujIo9YFmMzP+PqbOg5A/jyofjxJBoCR2qL742JSnybZw78PFD0hwlWYwWUdmLoF5/cZskgrOZsqN0BvHd2hjvHcqAee8ItQVyW/qzPfB/UNRS2ueje87kv4GrxguHGHlNvMCbfye5sFtBiLEiLs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB7546.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(52116014)(7416014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(10067099003)(261026121527099003)(261102123227099003)(261021121427099003)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IGPVpzUGJmzFA1RssIOYqlpvKUowhfSMZb8sIGwpzq+pfrvruZkaMJQ2/WB0?=
 =?us-ascii?Q?NX6UKqalu9GUma+PFKyvXHop+o8+IhDB7L5zEiYHXg4xo8jWp7nWiQ4cd04p?=
 =?us-ascii?Q?44nxTMiq0NafTXYaAxJt8/zJkTOMGihS+V5HTabJG63p9qjnDdeFgI6dxi/d?=
 =?us-ascii?Q?ekB6qLUxZeie2i8NmAzPp8hm471sQzlV8E9k1RD6SPdkxaOSjQvOKJeKttm8?=
 =?us-ascii?Q?+NWRMb+9xM57MSoS0XfS7YdFfBKLyZXGFpmjhv+h7hLPe9Fz0siAWQwdWQAO?=
 =?us-ascii?Q?tfOzwKMqgI/2TmprE7v0Xuk5a0tHPaviFIuAPkk/2vR0bgDwf+M6rMZTHmST?=
 =?us-ascii?Q?ju+Cudpa8JO2oPnLy/3MOt6yCCB2ucYpFyOQXZPdXSp5a2+j7qrxM4MHSY0E?=
 =?us-ascii?Q?iUA/dVUQh8Q7K6AujwGGaeYVekt32TZJMaltThiojDI98WD4QVySwhpoYR4w?=
 =?us-ascii?Q?GKSuS8mSZ70th5yFdF/kPp4uOo0JYJc+Uc9ueK8p97MHIiMF2BVsvGXV1ZMU?=
 =?us-ascii?Q?p3fmihldXD5u55kPBroPhZIo/Zr6kNBEP8dN5oAPfpibIYp5nKAv3AMReIS9?=
 =?us-ascii?Q?pnIY7R5FsEt+qGg29BeKvd4FHIZ4PFb85YYq4reuT2zUoW5t4ufiAdk88T5v?=
 =?us-ascii?Q?/BKLvd/NfBRrrucZrsmdISJZGE3sHynDp3MbIecha8Bmp4b8akSqq+7Bmj0b?=
 =?us-ascii?Q?Y4P9B/i0cxR39qBtDI2O731EZ7RM1Tlt2M/O0TEIp5dRV3KseKZpurfGt0P1?=
 =?us-ascii?Q?uM+bJ6puCWhbW//tJrr3/orXQhr8mI0J3nltBj/4Dmx8fzG3qn6MmDCy+rkn?=
 =?us-ascii?Q?JC2ZmJTTPfe1RWfJlwD1icnwi4B8SY2NUsmYZcbQ/F1UwcZOecZzCrf0YM8t?=
 =?us-ascii?Q?uTGyRlD+Syn2hlM6BHAysBHHKFN5R5rWZt4mDOpudVGVeBO7Jacge4BVkzQa?=
 =?us-ascii?Q?7arbJNGGW38tUM1Uq7Hb1zxB0KdXFUMgRm+i7uNPI7d5Hn7zTauuwRjmXlsm?=
 =?us-ascii?Q?nmmrXisr/YT5H8wYh1WP5ZW1EhxeHvt0294R/CE256PHbu/fVCitd1loble2?=
 =?us-ascii?Q?7Fz5nUf1VkmfAvl+hT0WBoWmyC9BAaF4upXqrpXy3dQVuIQJk3oa2HNlP7Mf?=
 =?us-ascii?Q?/Y4F5FqVPSi/2LmUoVtonYwmbqGKnATZFdm6j1tNR5HATmmBzrK7WYhD1oCH?=
 =?us-ascii?Q?5wNjHb4VbyrDFKVpoF6SLPIrnMJUktS3m+mVHW5UoVBne/Chag6+KC98HAJe?=
 =?us-ascii?Q?zNdXnsJFJlzs2IlyuaLVZiTqLUallEtpddAmtxYdkT/XtCJzVCszTopLPZaD?=
 =?us-ascii?Q?LMpkXwtV1i5jh6cYZPOAx326WTDLY0nnaX8pGVNvWPjpwl5WZqiUEWF8nE/W?=
 =?us-ascii?Q?zHgVSSVPfAotQ0m7TUGnAo0RmF9pav4RfyTzUcTkNCK0WGXM9X1pnuZdJHHj?=
 =?us-ascii?Q?eWjUzlwpyWmekUjnqu4/rTUHubn3z7wS9Ae0f0CJrcE4PqJVDeLMK2OajcgP?=
 =?us-ascii?Q?ELrpAAOecxuKimD4C4kH9Cf709mY95yfoBZI/FXooPgJkSS67aJvpOf/o7yQ?=
 =?us-ascii?Q?zc/ufzB7wIrJ3SSGZsTBukIi37y5do25c0AyYZgYHUEoaECPcBzyRpEGws12?=
 =?us-ascii?Q?WuzK44oBpozUrDg8gmOUNC4/z3r4NchWvbi4rhHhYnjBFTmWphv/RlJ5ejNB?=
 =?us-ascii?Q?+S4r6TUviDZGD+/cEa1R7RgvfI6aWOojiGESUt6DXjxyuHtLTcakTCWl4T75?=
 =?us-ascii?Q?P2/HkPKiUVT7OcYQZGXIKYvxaKE43fn2kNDBpx2Tcau0NfaCbVpbOdxtw1ry?=
X-MS-Exchange-AntiSpam-MessageData-1: nwKTnrsCTtmH0nYtkRbux1eVKek6s0enxeE=
X-Exchange-RoutingPolicyChecked:
	IyFtMGRH8uQxQZ+SAS34ZdD5iRsGYuvmxizIdIl0T+QFRizHHene0wEzcy2aLnCtWett9mWzdAhjjsXKir3ZvldXXcU23phyPjYmnQfbb+oqguJud3omIPPnP9n6f7qcbSOfOrVP9MN2qvKjVn8akXktG994prznNbpvSuDTkN6nbdkcA9TADNmfBBpiwPVNaaTH2K9ULiKnwLLjhguNMBuTzFFawGm59+QOQCMghLXgIHOViH4X7bsrnQsS+MX6jKeuXlgbaJBLOUNIkN3JEaDpR4lyF/UmTtYzE+BMAJSk/CsH75ge9DwhhxSgw3S51NXsxg2mqnhOON3oD1Libg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f7290d7-42c9-4670-7782-08df4fadfa94
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB7546.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:21:16.4644
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nI/xAF4+6Y9gKNHLzyw3AxegQ5TzaouJx8SxF4mR2NSXAQgh3lJmzISTmLH4xG+jmg7EkCdgJg43GPvnHog0RXvLQaGOzkc8fKD6PlJ0AVM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6195
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXzk7arC2E0xSU
 kGxzw8qzZ8zX+pJgQDV/YuFJ1FCPm9Hk0g8ZMaqh5JQX+N0dju45ZSQ4Oj8381yk25nUDrxZwXK
 D10jGLPPLXvBRmnJArgqNwzL3Hi53lPerL2b5e+T7s7ig4dplzTu
X-Proofpoint-ORIG-GUID: H1BVJZ9zHuVXlYphHzLpsJMd_qfZr0lB
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b0ec9d3 cx=c_pps
 a=7YB+2G0If1l7sHkNSTuqNQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=t7CeM3EgAAAA:8
 a=TLGPIvUME9e55VDDQyAA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: H1BVJZ9zHuVXlYphHzLpsJMd_qfZr0lB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXx3w2PdXU4L6c
 9BRRZ+9OqD68UToMylKo3vpCrnwFS9DaoKTcEfWTqgsyDqHwaAXz/b4Xo0ZqDeELMUdFHUEfnAY
 yHmQYQcO/1A5gig+hBIeFUw+7Iv1f4W5XFzkZ2rFYtK3OmJ6LahjVVPR5082sGyggol+PLacmnJ
 8XAu0ws8OZWLZeWOU4OCZBuS0dtuoIR7HjLYJ0fTusUei6Qi+sDtxlU+qpVhoW4dl1YZIU0DNYD
 DGEAN1j/THkXOHpNLXguQWHJOET/fCbHvcyvu+u5/CjoWKzFIO4lGYUUd2XPSJkjrIe7Hg+TjHi
 i2PxHpH2Of4OQplOQUlYGtXxcgFTTQL0eINZ18zYcpvFlqA98ubjey6FkD/prez86qTKSO+xUQH
 +3rqoct9wuRI2GPOHiTIfIY/4Ik2AkKfD0kJWHKn/EoiuIlb/78+r/MMxN+2Ma2iCqkZz9gvbcp
 LzozdSbwARDee1I8Drw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0
 spamscore=0 phishscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

Hi Aaron,

Tested v18 on top of 946d9ed1aa02 in QEMU/KVM (4 vCPUs in 2 sockets,
NVMe + virtio-blk, isolcpus=managed_irq,2-3), every patch built and
booted, plus the full series with lockdep:

- With the whole series no queue interrupt lands on an isolated CPU,
  and with 9/9 neither does an admin / config vector (before 9/9
  nvme0q0 and virtio0-config were still effective on CPU 2).
- The new hotplug rules in 5/9 behave as described: offlining CPU 1
  while isolated CPU 2 (same hctx) is online is refused; after
  offlining 2 first it works; onlining 2 while its hctx has no online
  housekeeping CPU is refused and rolled back; after onlining 1 it
  works. No lockdep splat in these paths.
- Reads from isolated CPU 2 (3 x 20000 O_DIRECT per disk): p50 24 us
  (NVMe) / 20 us (virtio-blk); CPU 2 gets ~1 IPI per read and no
  device interrupt.

The IRQD_AFFINITY_SET hunk you added to 9/9 looks right to me; it
makes the platform IRQ path behave like alloc_descs(). I could not
test that path here (QEMU x86, PCI/MSI-X only).

Two things I noticed while testing:

1. Bisectability: with 4/9 applied but not 7/9, nr_hw_queues follows
   the housekeeping CPUs while the managed vectors are still spread
   over all CPUs, so each device ends up with a single active hctx and
   nvme0q2 / virtio0-req.1 fire on isolated CPUs for 4/9..6/9. With
   7/9 moved before 4/9 (1-3, 7, 4-6, 8, 9; it applies cleanly) every
   step from there on has no queue interrupt on an isolated CPU.

2. NUMA locality: with 8 CPUs in 2 nodes and isolcpus=managed_irq,5-7,
   CPUs 6 and 7 (node 1) are mapped to the queues of CPUs 1 and 3
   (node 0) although CPU 4's queue is on their node.

For the series except 6/9 (virtio-fs not exercised here):

Tested-by: Ionut Nechita <ionut.nechita@windriver.com>

Thanks,
Ionut
