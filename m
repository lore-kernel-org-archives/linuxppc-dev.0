Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2500D606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 06:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oDBbHgHs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqgyY6FRQz30WT;
	Thu, 17 Dec 2026 17:35:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::bb"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797489333;
	cv=none; b=VIUkobx5ajgCHBBNwGzl8Lq1kwH8YJ8JnxRLtIrtSYnTn7Y0dzMqLzzAtmNOWEWwrhCTXWGPXxvO1VBmZlNeujZiK98MRLCSdPkh/9dzMKV7PS+EiFl/SfkOpCsmGhj0oC9XOoLaIQgig5OUkDNxJ2nhwR185WmDRt4Z+PEHRIFiWT7R75BhWGbxU2MhLFPf4FmWb7jN3PAY4Du3dNg7GcQbCzKqee1AX6s3IESUXCOuqPFxlmiEqhBz+52WXYkH00CApo03z+PF1qg3TlIK7PvBuQMFIaVvlMk0bGqgeCHUBEh2BqgO81gE8ZjnujMmvlR+jesc99eZ/tO0ogMgvg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797489333; c=relaxed/relaxed;
	bh=u9nwdL4HxTo2QquakblGDJvqUCv5WPgnogdr6p9LAsM=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=I3IC12qKdehjXkgLBczTCUAAkZq6ngvHRHjdgmbc82Q37OIVPZKcXyYOLOvvv6NoBBsh+TDJGSID35nb+qWqHOFuImhH/sfLPn7ND90xQ+tz/KPV09xON/XHBL4G7V8emL7CKz9zdlU/jundbpIeBAY5vWGuNGKOe32kLivUmFNDUfSOz+DNf6ycQgHv3cB5m3SPwlfNkgWqhsSXdkQxK1cm/VliJdfrQV0hj0GlnK15zs8ei73LrOiLLpBDaFe70rzDFkmzJONDKuSZXpZQVmQCtbKZhM7Hs81enbBQqkzvY3WfIjpL5tXLac8lmAOgiX39qbtKqCXyt3GjIkEq7A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oDBbHgHs; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::bb; helo=mta0.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oDBbHgHs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::bb; helo=mta0.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-187.mta0.migadu.com [IPv6:2001:41d0:1004:224b::bb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqgyX5XZmz30WQ
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 17:35:32 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=u9nwdL4HxTo2QquakblGDJvqUCv5WPgnogdr6p9LAsM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797489314; v=1; x=1798094114;
 b=oDBbHgHsJmNxY3oBup6PSeYQpF73hhL0hKpqBFbyzvD6kEiRRVbRWZStZFWOpHyi/dd7sBzd
 z29+pUF95hhaRUvBBXXetDt5Sy/uAN5Xt++8IIZ7inEdXWfAYamaGUiQ5CzaaL7xlrH1VLlgd9j
 QS2XkWdswTfe79ufQrAYqlEQ=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id e951989d497cf85f;
	Thu, 17 Dec 2026 06:35:12 +0000
X-Mizu-Trace-ID: e951989d497cf85f
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 2/3] dax/bus: fix device name leak in
 __devm_create_dev_dax() error paths
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <e1980fb12d61ed42c35d427384240da068e20f7c.1797170921.git.ritesh.list@gmail.com>
Date: Thu, 17 Dec 2026 14:34:58 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 nvdimm@lists.linux.dev,
 linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 linuxppc-dev@lists.ozlabs.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <D3CEC3AF-C5D9-422A-9952-768D03817352@linux.dev>
References: <cover.1797170921.git.ritesh.list@gmail.com>
 <e1980fb12d61ed42c35d427384240da068e20f7c.1797170921.git.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 13, 2026, at 23:07, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> __devm_create_dev_dax() calls device_initialize() and dev_set_name()
> before it allocates the initial range, the pgmap copy and the =
dax_device.
> When one of those three steps fails, the err_range, err_pgmap and
> err_alloc_dax exits free the dev_dax with kfree(). The name that
> dev_set_name() allocated belongs to the embedded kobject and is only
> freed when the last reference is dropped with put_device(), so it is
> leaked.
>=20
> While at it, let's improve the error handling and route every failure =
to
> err_put, after the device_initialize() is called.
>=20
> Fixes: c2f3011ee697 ("device-dax: add an allocation interface for =
device-dax instances")
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


