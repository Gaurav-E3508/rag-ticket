package com.gaurav.ticketservice.ticket;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class TicketService {

    private final TicketRepository repository;

    public TicketService(TicketRepository repository) {
        this.repository = repository;
    }

    @Transactional
    public TicketResponse create(CreateTicketRequest request) {
        Ticket saved = repository.save(
                new Ticket(
                        request.title(),
                        request.description()
                )
        );
        return TicketResponse.from(saved);
    }
}