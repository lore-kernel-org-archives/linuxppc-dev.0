Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0554606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 06:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HPHFJ3H+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqgwf1FPmz30WT;
	Thu, 17 Dec 2026 17:33:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::82"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797489234;
	cv=none; b=LMtObQsvZfIaVtXOTg1SLAlcgY4U+jBxdhaY0HDyEHRrA/eVfucfDplmEW2jrkf78Y4TCBkBQhFlBtwkipOuvcgEO82pKbAR+00VfKjL6n8A9kslyK/HoJehCB/eWPAF1E4Np+CRIR1uiyyS30435yUNZcSjbnQF2Otlc8/UtkULf8HZKMequ+GLue1H52P++vKr0GlRFl5cIcSuvJEu8jGaFDfGirSRsUyiKOVa1klc71dU4kzS4pOlkDDNr3P9PvhPc8EVnyCKe1RM8eCYwinNGMP0JV6p5BkvjVVPJr1E0sRhd0sMVzFbKCgTWMNX5yAFlY6XPLXqHcco+6bX+w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797489234; c=relaxed/relaxed;
	bh=hYPRkA8HLvbRkOAlUX/vqca7vhTMEs+r5YzNfiiLrX4=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=DUoILTwu1MYq969Jt+YMZuwGewbrdBF6ZDSydB3mVR2oIfriKvNPSLcEIwYDNiCGYcS4GN2MOjQEW8ej/8oFD/ToXobgiQePtmKcpLmfBwdz8Xdqts2p7P5v9/cFXNojh5zZkUOlsVyMMAgXZIIeRDC8gUkRejaj3ubRtDwb79ALHRAJOSA4b+frLkQjQeHC/wB/WKr8UFhQnQCecSf8AQXL02uvKyoIzH8J1kOV2XDn7zqBGjM4i4gyoEryTpW50R7eNRgPS6Yoyj3NVcm8zPNMdbFu5hIxfiuNYrN6n405iAgo9yz4Q1/IMOgfAC050tpArjDUeDV5t8ObEC3XMQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HPHFJ3H+; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::82; helo=mta0.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HPHFJ3H+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::82; helo=mta0.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-130.mta0.migadu.com [IPv6:2001:41d0:1004:224b::82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqgwZ1RfJz30WQ
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 17:33:49 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=hYPRkA8HLvbRkOAlUX/vqca7vhTMEs+r5YzNfiiLrX4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797489210; v=1; x=1798094010;
 b=HPHFJ3H+Qb7PcUjDDq1hJWD65jCeDmBFpFnkz0pfWcBE+p/mOrkLaXl7vY+F5IOPwgk8AypO
 ZQvzGHuw5dpNxziHfmTaIrFlM9a/ud3/ShM1uDgDnKml8UskMGkO7xU5A1ahV8RBOHRCeFxaTzm
 svt4d1gRO7ksEJLvK9e5Cg+Q=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id d4f48469634382fa;
	Thu, 17 Dec 2026 06:33:30 +0000
X-Mizu-Trace-ID: d4f48469634382fa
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
Subject: Re: [PATCH 1/3] dax/bus: Fix dev_dax range leak when device_add fails
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <fddbf8459a1a0fe30522b478c008cbebad979624.1797170921.git.ritesh.list@gmail.com>
Date: Thu, 17 Dec 2026 14:33:16 +0800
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
Message-Id: <52BF283D-AA5E-4AF0-BAB8-6D73F3BBDC39@linux.dev>
References: <cover.1797170921.git.ritesh.list@gmail.com>
 <fddbf8459a1a0fe30522b478c008cbebad979624.1797170921.git.ritesh.list@gmail.com>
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
> When device_add fails, we never release the ranges which are allocated
> by alloc_dev_dax_range(). dev_dax_release() frees the id, the pgmap =
and
> dev_dax, but not the ranges.
>=20
> So let's explicitly call free_dev_dax_ranges() when device_add() =
fails.
>=20
> Fixes: 6268d7da4d19 ("device-dax: Fix range release")
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


