Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC53606BF64
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8DRZqxT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnvTl0hVFz2yjg;
	Mon, 14 Dec 2026 20:07:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797239275;
	cv=none; b=NQ5aAuHDtr6FdsXbuScnPwvey/oKZCGlbjtYEjxtrF7C73K56RzvSHUR8D5P67Ci1TTjKBQnJlvj0xiNpGE0f2XVoN+CQw98T4gALLCU3iELp4Xi8Pl/1Lz62zRDrdV4wspzfU/kIezczrtr673CUvnLqZygQNIxBIkZYb6p8OTymf9/ZYw74VLD6ig2oo8mLrcDyZ+/NpG2taIsCCyxqbR/PuXuQOtKgfh+u5ddQmDkvnd7qObThcXM+nGiaWaus0OtbACFR4DREDuw8ztBQ/MBeFdcdeUmS1cI+/dNlvDjUtICl8qGC29+GybIDC2vio9AojbxceF1FjxeQS1wRA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797239275; c=relaxed/relaxed;
	bh=ONZ63O8ShoJLAWIb2KDU3ga25QBKtz+rygtvlKl4B1g=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=QcnkftXFTZjZQDIJHJab+kCke7RSwGLo8vDbhZUpJbiRuaEA/B22+cVUBJRjz5g1stwbcETVk2Y5HcwAakreOTEigPK7oDc77blLHTmqJkypHYTuJ/eJwVtQO1oU61qZXeyhD2ej2lnwn4UbVjjZIqslFAHJV2OFmmWW6EOghqYNpm1LQWvfp2Rd9r4+uQ6OB2HqqmML0cMxxtAAM5EHCm5Xlq/uc2u4piKq3q6gnoK5/U3zDJ9VgpI3DO/TkDmtslFBOmO29TGKTcPqVKUUPPa2RrI8/RkT+VdWghhVNPdMb9SqQjMBjZjzA6ei3Pbm2prf4N5xk8IbniHk8yfQ0g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8DRZqxT; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8DRZqxT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnvTk1T0Bz2y7p
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 20:07:54 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3F90B60D05;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F3331F01564;
	Mon, 14 Dec 2026 09:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239270;
	bh=ONZ63O8ShoJLAWIb2KDU3ga25QBKtz+rygtvlKl4B1g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g8DRZqxTwl3XpIZ4qUlcUyTWcX5A6R/o/ihJKxzTxTgmadQqhv/fO+80kp1+NoGKO
	 6xldB7XOGhVFIrmg+AW+nLkQFWLOaXxYz4nNdLhnG4F90Og20/MI2wWmjZlvwfQPjC
	 dg42QTp1CdNS5/O6OYFJ1DR/p0/jYC5BdNilBtPLBJjluHt4cwQ7PbSd7hiWaAPVoQ
	 xwcZTYv9Ma97+iqFTS9Y5ajkszb2yhqKmr3riEJOAz7NykQjRcQfQF9VTN0vFuO3L4
	 i1/ECX14hXF+FCiaJwNzFoCIOu/dflXYVse4tcVcDo757qHvGK740dBpwWz+1lZae2
	 n4PDRuKxUkybg==
Date: Mon, 14 Dec 2026 10:07:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Tyrel Datwyler <tyreld@linux.ibm.com>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, linux-scsi@vger.kernel.org, 
	"Martin K. Petersen" <mkp@kernel.org>
Subject: Re: [PATCH] scsi: ibmvscsi: init event pool before registering the
 CRQ
Message-ID: <20261214-hungry-earwig-of-pizza-3d25a2@quoll>
References: <20261214082945.2497672-1-yuanfuxie@stu.pku.edu.cn>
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
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214082945.2497672-1-yuanfuxie@stu.pku.edu.cn>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 14 Dec 2026 16:29:45 +0800, Yuanfu Xie wrote:
> ibmvscsi_probe() registers the CRQ and enables its interrupt in
> ibmvscsi_init_crq_queue() before initialize_event_pool() allocates the
> event pool.  The VIOS partner may send VIOSRP_CRQ_INIT as soon as the
> interrupt is enabled; the tasklet then runs init_adapter() and
> send_mad_adapter_info(), which find the zeroed pool and hit
> BUG_ON(!evt_struct) or dereference pool->events before it is allocated.
> Allocate the event pool before the CRQ is registered, and release it on
> the later failure paths.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Cross-compile-tested for ppc64le on v7.3 (c03c1a14507d) with the
> default and W=1 configurations: no new warnings.  The patch applies
> cleanly to v7.4-rc6 (292ac9b693fa).  Not runtime-tested: triggering
> needs a PowerVM/VIOS partner that sends VIOSRP_CRQ_INIT right after
> the CRQ is registered.
> 
>  drivers/scsi/ibmvscsi/ibmvscsi.c | 12 +++++++-----
>  1 file changed, 7 insertions(+), 5 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





