Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA02606A32F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 21:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=4ZZFRpNS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjwVb6Q46z2xSF;
	Tue, 08 Dec 2026 08:39:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=216.40.44.10
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796679591;
	cv=none; b=kGmZjE5wb2h0ulW18Nmg88QJbGuijmwXLsjETc9CaEqrOJ6JxIVGjnaHo5iLJn11aL6S/w0z19tMX7AFJ5YsON8Ncvk9wDNGhxYSQAlUFiiu+WrWg4A3hsP91Aw+5fyZbyZB3VGLL/PM7UazCT08/F4F4db7M2MjyOFXKDbxqcKNVZfNyTYV05WeZ4cGh7xr4rfizsZwUvN3ujr5iY7dXa8Xto1aMwOUX2dtygZfd7Qpyza3DUEiakS35QPcs6eUWEBk1v1BWLpQ4K+OkMOn39RIO1Tl8gXsdod5nc8f/l2ky51PgEjNG+HoKYyf0YgpryArNFaZr5eYKMpvgpve0w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796679591; c=relaxed/relaxed;
	bh=rhSdicwfJU/Pc4Q+NDP157mb75h6ZWql/yp3hRDQ5zY=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Rdii6gH9iHcaiyydlsbZpXmHhfkxtW0mO6OjBsNn7UExtRRF6YV3NNgKmZ7+0supTtZjuTxHQwYhuXy35oJwnzRj3At/EC80H/Q1j7ZQIetWbtgjVE7PqH+8B6uve1SnppAUG84ob9RUfqLayu8/UdO69JBWIzl6FhvUM/NYCmbrk2pSJ/nPEkwaXrMc2ko5VxmDYReUgWQ4jz2Wzn+SBae+/VgNHHcJHDojTaxowt6sptBnD7RcgGD7Q0AQw89FpQYiLWOC4kdMvXnbXhDJB4D3DnsLp9QnfY589cu+OWAlIIz77y0dBQiE6YSOrEQz9PdpgWz2wN/+j2SPfD+TSw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=goodmis.org; dkim=pass (1024-bit key; unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=4ZZFRpNS; dkim-atps=neutral; spf=pass (client-ip=216.40.44.10; helo=relay.hostedemail.com; envelope-from=rostedt@goodmis.org; receiver=lists.ozlabs.org) smtp.mailfrom=goodmis.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=4ZZFRpNS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=goodmis.org (client-ip=216.40.44.10; helo=relay.hostedemail.com; envelope-from=rostedt@goodmis.org; receiver=lists.ozlabs.org)
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjwVY2RtDz2xLG
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 08:39:47 +1100 (AEDT)
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AF8A5C0A1C;
	Mon,  7 Dec 2026 21:39:41 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id 6D4C218;
	Mon,  7 Dec 2026 21:39:37 +0000 (UTC)
Date: Mon, 7 Dec 2026 16:39:35 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, x86@kernel.org, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik
 <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Huacai
 Chen <chenhuacai@kernel.org>, linux-trace-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 linux-s390@vger.kernel.org, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] llist: add __llist_add_ordered()
Message-ID: <20261207163935.4b062d87@gandalf.local.home>
In-Reply-To: <20261207210534.47295-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
	<20261207210534.47295-1-evanfengff@gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 6D4C218
X-Stat-Signature: fygwwhers8zdz4nkpi6ig5ef1qyxfq9q
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+3eA1Cn5Lyu3T2SPSRvohs6CJWzxbgq2o=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=rhSdicwfJU/Pc4Q+NDP157mb75h6ZWql/yp3hRDQ5zY=; b=4ZZFRpNSUpPhQOCB1rOtwuvIw8a2t/kZspH5wpePx/PiU0ZPBlGqOAIHgU898Y7t9BCUlWKWyaMoCNePGL7+bopYDm3on+TnDrf3sBJEgVpXtB3aiIJo+Shn9eGbqiNBb/PAZNwve+Fuy/clatJU6vuIPoxsc/Tx6a1dCrqRDvY=
X-HE-Tag: 1796679577-760866
X-HE-Meta: U2FsdGVkX18KQRa8ObG2i1au9/x0joHw0nzHirFzdKEWTUtVenF3oS/aj8G3iroYHLfygDpW1CwF6QjUMugTTnlmQVB12WJL6q+Bpm1swQxQSrkiPbpYU9q8R+yfauGwu2YzxBXkfE088Dr01t+O2rcnAxzHjN+/QFI8oBcxYb8J0Jogaf1xEyMXjJj94n1GYeSNR9OG/zHdA47tfBQCd3OjP1KHgfnouNBEudombMXA2TWmG3QqK+SD+Cyvxq+HZ9V+MXWnqGdmTRsEgC7nMhZYrNd+ZhLW/FxyF2Z9vS7zIAGy3xiCqRL5R5pDRqCafdLSmZKfvxcmZqLxQrTdMY0+RkYCy9SaDag/5pf0QQ4AZNl697d+Dw==
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon,  7 Dec 2026 13:05:32 -0800
Yifan Feng <evanfengff@gmail.com> wrote:

> __llist_add() adds an entry with two plain stores, which the compiler
> may reorder.  That is fine as long as nothing else looks at the list
> meanwhile, but not when an interrupt or NMI handler on the same CPU
> walks it: the handler could reach the new entry before its next pointer
> is set.
> 
> Add __llist_add_ordered(), which sets the next pointer of the new entry
> and only then makes the head point to it, with WRITE_ONCE() and a
> barrier() in between.
> 
> rethook_hook() will use it for current->rethooks, which the stack
> unwinders walk from interrupt and NMI context.
> 
> Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---
>  include/linux/llist.h | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/include/linux/llist.h b/include/linux/llist.h
> index 413249764f7b..129f38ee6acf 100644
> --- a/include/linux/llist.h
> +++ b/include/linux/llist.h
> @@ -270,6 +270,14 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
>  	return __llist_add_batch(new, new, head);
>  }
>  

Please add kernel doc to why this is special.

-- Steve

> +static inline void __llist_add_ordered(struct llist_node *new,
> +				       struct llist_head *head)
> +{
> +	WRITE_ONCE(new->next, head->first);
> +	barrier();
> +	WRITE_ONCE(head->first, new);
> +}
> +
>  /**
>   * llist_del_all - delete all entries from lock-less list
>   * @head:	the head of lock-less list to delete all entries


