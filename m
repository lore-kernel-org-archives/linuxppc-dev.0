Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0D2606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 00:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=KyE0lGYi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvr5m6S32z2ySS;
	Thu, 24 Dec 2026 11:56:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::433"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798073772;
	cv=none; b=PFoZf9C9e/L/grDE1jHLSILIkJ/D2htXE7B3BweDqnRlSQI+G0LsIkkgi0XiaoPwqdiFl9F3uB6R4d5shAsKR3OASwhuAOsCgvKsEQpt9JvVopmK7cbT1dcznvM90QnLAHhmGjvklMYAuNtWUzLSyeNuLEJjBb7aTDlgtCKdxDSUJHKictXucd3+vdLewaq0Pbb/i/7eTHRl95ax2Xgx2xyVcele0CpbRHqJFwP7klkgcFMGEY+3j1BW0Ao0W8S//lTpMTbNs9IIm5ntUDsD10YmWgztyqgqZGW4JSoamDem+/lpKoh77v1fETe9xgmccXDvgRtBIbfqoVLcxJ2l3w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798073772; c=relaxed/relaxed;
	bh=GGW+vTYbiAnrBhCFpenn5YPZaBj5RU1DvIZZxhplXoI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=LtD6hGq+LCp9b7gyIsPo3FxiP9nTqSLEWf10hM+ZgTgccQ60fU9xa08InZWndGrubB8jLpyrY24jV4PLLpD08fSQ8YjtFUG/7QOxICa3JSsJX+wqowDqhIY9kon6CjUoTLnjx1Op6BwaJzeFkC64YjALWXmWDlWIW1zObvOU1lomBW5mBAxS+tc/o2+X5Gp7xOHXzmJjnU6YfKm5+5AHUgvAV1Fggiw1MaSsdjhu7fJGI2uEDCFrFw9fdBTPTlLLR+Re/Gs6q8F00v/J5ZxwnW2IqyO3dtzG7FJKWveT1U306OTWhNb8PHTF+KfwAnqykfD0NkYgCEQmiYKFF+M7cw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=KyE0lGYi; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=KyE0lGYi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pf1-x433.google.com (mail-pf1-x433.google.com [IPv6:2607:f8b0:4864:20::433])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvr5k40nnz2yPq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 11:56:09 +1100 (AEDT)
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so1072746b3a.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 16:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798073768; x=1798678568; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GGW+vTYbiAnrBhCFpenn5YPZaBj5RU1DvIZZxhplXoI=;
        b=KyE0lGYi5UrswnPrw/oKtWbFucz4N3KWAEbRTEOAPOJLi6ANEhNkKgNRz0FVjSUxth
         5Wo7wRt1MKeEjZFBOBuHQU1hmxuEML3hb8zfwTJtEe8+iTdMeLVF+Po/e01xVQseVSmt
         vi6SkT6NiEjOVq7MWzENuFqC+RiYIa9y16E+M7WJJYdmO89jWgIXRUQypHN/XyimiDZz
         FvdgUfREEWuD1oqdu22cxjj0zZ3b1Sv+1g1kh4i7AZCjVQHYY0QAIXwOd9cEFg5uTGri
         QmjmfMPQE9XKIZWT3OFHRDSV/Z/iz7STnVgBPZ4nyRM2zTVmjoquUUVguZx9M3PcPiMJ
         QBXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798073768; x=1798678568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GGW+vTYbiAnrBhCFpenn5YPZaBj5RU1DvIZZxhplXoI=;
        b=EWch/KnhmZCaJX4xqKS/rwIo9gE+Z0zUE1vt7x74wOyaiyCUpJQTtRRtAdjGpNffJi
         qDfyjG8Z9K8WRmCijjz+UCv+q3SbMO796FQx8GW4dodtikJszBp3PmcapRqgpOXg/MEx
         xBEaj7bt/cGrUom6ZYdZqyncUpXM2l8o/S3M/gDRjhVi47tQt0uMYU/dMc0Ke6aQja8f
         Y8Y2W/yfQK10OzFvM0DlJ5Zno50GNxYWoyURb7sFa1ksDKo86h99u1eVXvbeHVi4cRq8
         RjQQhSjpw60I1u8wdrmLgcf1ap0WNuuRGca4n/+weTOyj4hGXNV5M6mgQWggdjXMwCQY
         0jRQ==
X-Forwarded-Encrypted: i=1; AL+hErHSeE4pCUSmdcJLkPp6V7hn+JiwXOHYV1wxIFvxNNAOj/BVanyjF412X2Ly5KchedtEptxDL15ASstdMrw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGIrg78zIUUcqlNvMrEKO/59D5prY5Uf9gM5iEXCXRf4rReGtbC
	70ExBoUTRGQwgZZ45ZZa1NzB+DQFeEl4KlJ4/P/FAqFOwFvY6kJqWxZxfITWv1swXyo=
X-Gm-Gg: AZFdTZfc0jhN0s2CgREFqTLqAvvqy0hezDrK27eIG6BoAvIXFWsRgoP+eSBO/hfXRk7
	5MTjuqYA5LyyipMXhvx3R+5fIv2CTpZtszGFsGXYVAvHyZhoLJ5lonqzcUoyGNskHGlO0PeGZvD
	572xuD/+y6xLOvMtx7gNO1lKAbjXh5IH1Q4Gw7K4Ta1Eaw6q5ZteGDipKRO2+jj+8KosQ1ALhO6
	/BlyAYQlmpLHyP36J2WamcwMBZ7C31K5cZf6Vnd3ZF2nt0DsMxqK8B4rcACPzQhFn3SV/Oweldn
	Tt4ShOun23G3tnOrPGgQmIHHNl4Q21AZ49SZIRD/NEq/sdxy2CFU7jZ0cjOY7iGJqyjGxJ91ZyX
	Ir2YMO4DuScEPA6W1TMZOBd5bPj+tAKSR4e/WrUIlgWZKLco/s33jjbbKc7wmd67reQTm3HoJgk
	T5cpM6iPkeU0wKhY0RC4p9uZjxrg6rzmqsKqeN1JZzHtB94jJH9fBGnEUdMBEJbuSgw+ofMqT27
	hoqewqwB0eD68uTvqTgysqXrp48KKD7qlTt1bHLU8DlUFvPH/kZLToVnAqdwlvbdwLlFQWP9IBY
	NR1XqQHCcvvc+Ko5qN/1ZOiXXl3fO4JUsst3b6H71EzJx10JvNYuBZfT8ZfycZIUCWp8XOzvXWg
	OsdfuK45DfaSvutDb0NpXThqGH63KsMKc445kyOsxF2MKX0kecFXpr6AE5VIVy/oUVVWY9SRhVR
	xmsUvJoBUMtVKToT9x0Fxq6iqd1ZOMPtNP/TEW
X-Received: by 2002:a05:6a00:f87:b0:8e0:e493:ca26 with SMTP id d2e1a72fcca58-8f274b9ccc2mr5154982b3a.4.1798073767657;
        Wed, 23 Dec 2026 16:56:07 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-2c7d-4df1-bd3c-f324.sta.dodo.net.au. [2403:4800:34cf:9200:2c7d:4df1:bd3c:f324])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098690sm11964965b3a.2.2026.12.23.16.56.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 16:56:07 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Christophe Leroy <chleroy@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Segher Boessenkool <segher@kernel.crashing.org>,
	Julian Vetter <julian@outer-limits.org>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Donnellan <andrew+kernel@donnellan.id.au>
Subject: Re: [PATCH 1/2] powerpc/io: Use machine word accesses in the I/O block operations
Date: Thu, 24 Dec 2026 11:55:56 +1100
Message-ID: <20261224005556.51719-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <7e140d61-0931-4332-bfd2-4e6aac83a12f@kernel.org>
References: <7e140d61-0931-4332-bfd2-4e6aac83a12f@kernel.org>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026, Christophe Leroy (CS GROUP) wrote:
> So the above anwers your question, accesses to a guarded mapping don't
> need eieio

Thanks. With that pointer I went and read the 64-bit side properly, and
it says the same. Power ISA Version 3.0C, Book II, section 1.7.1
"Storage Access Ordering" [1]:

  If two Store instructions or two Load instructions specify storage
  locations that are both Caching Inhibited and Guarded, the
  corresponding storage accesses are performed in program order with
  respect to any processor or mechanism.

and the programming note next to eieio in section 4.6.3 "Memory Barrier
Instructions":

  Because loads, and separately stores, to storage that is both Caching
  Inhibited and Guarded are performed in program order (see Section
  1.7.1, "Storage Access Ordering" on page 823), eieio is needed for
  such storage only when loads must be ordered with respect to stores.

_memcpy_fromio() only loads from the device, so for ioremap() that
settles it on both.

> Don't understand your reasoning. Above it is said:
>
>    eieio could be useful in the rare event that a region where
> speculative accesses are not allowed lies in the middle of a non-guarded
> page

I was reading the ISA, not the 8xx manual, and I should have said so.
The same section 4.6.3 lists what eieio orders:

  1. Loads and stores to storage that is both Caching Inhibited and
     Guarded, and stores to main storage caused by stores to storage
     that is Write Through Required.

  2. Stores to storage that is Memory Coherence Required and is neither
     Write Through Required nor Caching Inhibited.

ioremap_wc() gives Caching Inhibited without Guarded, on hash and on
radix. A load from that is in neither set, so as I read it the eieio in
the loop orders nothing there on 64-bit Book3S. What you quote for 8xx is a
different case, and I cannot make the same claim for it.

> The question is, do we want ordered reads when reading a write-combine
> mapping. If yes, then eieio is needed for reads.

For 8xx and the others the argument has to come from the API then, not
from the architecture. device-io.rst says of ioremap_wc():

  * The CPU may speculatively issue reads from the device that the
    program didn't actually execute, and may choose to basically read
    whatever it wants.
  * The CPU may reorder operations as long as the result is consistent
    from the program's point of view.

so I read it as: a driver that asks for ioremap_wc() has given up both
things the eieio could protect. The same document also has the sentence
you pointed at first, that memset and memcpy "are not guaranteed to copy
data in order", next to memcpy_fromio(), and it does not say which of
the two wins for a write-combining mapping. Arnd, is the intent that the
block functions keep the order only as far as the mapping does?

> Best solution in that case would probably be to have two versions of
> _memcpy_fromio(), one without the eieio for guarded mappings and one
> with eieio for non-guarded mappings.

_memcpy_fromio() only gets an address, so the caller would have to say
which kind of mapping it has. I would rather not go there unless there
is a user that needs ordered reads from a write-combining mapping.

>> If they are not, patch 2 is wrong, and _memcpy_toio() and _memset_io()
>> have the same problem today: they have no eieio between their stores,
>> only the mb() at each end.
>
> Which is correct I think, because you want ordered access only when
> writing to a guarded mapping not when writing to a write-combine mapping.

Agreed, and the ISA text above covers the stores to a guarded mapping
too.

If the answer to the question above is that the order follows the
mapping, I will send patch 2 again on its own, once v2 of patch 1 has
been looked at, with these references in the commit message.

> DEF_MMIO_IN_X() and DEF_MMIO_IN_D() have the same sync so I would keep
> it until further analysis.

Agreed. Neither patch touches it.

Trung

[1] https://openpowerfoundation.org/specifications/isa/

